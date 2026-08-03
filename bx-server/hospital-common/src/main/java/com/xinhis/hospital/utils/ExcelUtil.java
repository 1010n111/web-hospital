package com.xinhis.hospital.utils;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.xinhis.hospital.annotation.Excel;
import com.xinhis.hospital.annotation.Excels;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.config.FileConfig;
import com.xinhis.hospital.exception.CustomException;
import org.apache.poi.hssf.usermodel.HSSFFont;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.ss.util.CellRangeAddressList;
import org.apache.poi.xssf.streaming.SXSSFWorkbook;
import org.apache.poi.xssf.usermodel.XSSFClientAnchor;
import org.apache.poi.xssf.usermodel.XSSFDataValidation;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.*;
import java.lang.reflect.Field;
import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Excel 导入导出工具。
 * 注意：避免在日志中输出行数据、单元格内容及个人/支付等敏感信息。
 */
public class ExcelUtil<T> {
    public static final int sheetSize = 65536;
    private static final Logger log = LoggerFactory.getLogger(ExcelUtil.class);
    private static final DecimalFormat DOUBLE_FORMAT = new DecimalFormat("######0.00");
    public Class<T> clazz;
    private String sheetName;
    private Excel.Type type;
    private Workbook wb;
    private Sheet sheet;
    private Map<String, CellStyle> styles;
    private List<T> list;
    private List<Object[]> fields;
    private short maxHeight;
    private final Map<Integer, Double> statistics = new HashMap();

    public ExcelUtil(Class<T> clazz) {
        this.clazz = clazz;
    }

    public static Drawing<?> getDrawingPatriarch(Sheet sheet) {
        if (sheet.getDrawingPatriarch() == null) {
            sheet.createDrawingPatriarch();
        }
        return sheet.getDrawingPatriarch();
    }

    public static String convertByExp(String propertyValue, String converterExp, String separator) {
        StringBuilder propertyString = new StringBuilder();
        String[] convertSource = converterExp.split(",");
        for (String item : convertSource) {
            String[] itemArray = item.split("=");
            if (StrUtil.containsAny(separator, propertyValue)) {
                String[] strArrSplit = propertyValue.split(separator);
                int length = strArrSplit.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        String value = strArrSplit[i];
                        if (!itemArray[0].equals(value)) {
                            i++;
                        } else {
                            propertyString.append(itemArray[1] + separator);
                            break;
                        }
                    }
                }
            } else if (itemArray[0].equals(propertyValue)) {
                return itemArray[1];
            }
        }
        return StrUtil.strip(propertyString.toString(), null, separator);
    }

    public static String reverseByExp(String propertyValue, String converterExp, String separator) {
        StringBuilder propertyString = new StringBuilder();
        String[] convertSource = converterExp.split(",");
        for (String item : convertSource) {
            String[] itemArray = item.split("=");
            if (StrUtil.containsAny(separator, propertyValue)) {
                String[] strArrSplit = propertyValue.split(separator);
                int length = strArrSplit.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        String value = strArrSplit[i];
                        if (!itemArray[1].equals(value)) {
                            i++;
                        } else {
                            propertyString.append(itemArray[0] + separator);
                            break;
                        }
                    }
                }
            } else if (itemArray[1].equals(propertyValue)) {
                return itemArray[0];
            }
        }
        return StrUtil.strip(propertyString.toString(), null, separator);
    }

    public static String convertDictByExp(String dictValue, String dictType, String separator) {
        return DictUtils.getDictLabel(dictType, dictValue, separator);
    }

    public static String reverseDictByExp(String dictLabel, String dictType, String separator) {
        return DictUtils.getDictValue(dictType, dictLabel, separator);
    }

    /**
     * 初始化导入或导出上下文。
     */
    public void init(List<T> list, String sheetName, Excel.Type type) {
        if (list == null) {
            list = new ArrayList();
        }
        this.list = list;
        this.sheetName = sheetName;
        this.type = type;
        createExcelField();
        createWorkbook();
    }

    /**
     * 导入第一个 sheet 的数据。
     */
    public List<T> importExcel(InputStream is) throws Exception {
        return importExcel("", is);
    }

    /**
     * 按 sheet 名导入数据。
     */
    public List<T> importExcel(String sheetName, InputStream is) throws Exception {
        Sheet sheet;
        this.type = Excel.Type.IMPORT;
        this.wb = WorkbookFactory.create(is);
        List<T> list = new ArrayList<>();
        if (Validator.isNotEmpty(sheetName)) {
            sheet = this.wb.getSheet(sheetName);
        } else {
            sheet = this.wb.getSheetAt(0);
        }
        if (sheet == null) {
            throw new IOException("文件sheet不存在");
        }
        int rows = sheet.getPhysicalNumberOfRows();
        if (rows > 0) {
            Map<String, Integer> cellMap = new HashMap<>();
            Row heard = sheet.getRow(0);
            for (int i = 0; i < heard.getPhysicalNumberOfCells(); i++) {
                Cell cell = heard.getCell(i);
                if (Validator.isNotNull(cell)) {
                    String value = getCellValue(heard, i).toString();
                    cellMap.put(value, Integer.valueOf(i));
                } else {
                    cellMap.put(null, Integer.valueOf(i));
                }
            }
            Field[] allFields = this.clazz.getDeclaredFields();
            Map<Integer, Field> fieldsMap = new HashMap<>();
            for (Field field : allFields) {
                Excel attr = field.getAnnotation(Excel.class);
                if (attr != null && (attr.type() == Excel.Type.ALL || attr.type() == this.type)) {
                    field.setAccessible(true);
                    Integer column = cellMap.get(attr.name());
                    if (column != null) {
                        fieldsMap.put(column, field);
                    }
                }
            }
            for (int i2 = 1; i2 < rows; i2++) {
                Row row = sheet.getRow(i2);
                if (row != null) {
                    T entity = null;
                    for (Map.Entry<Integer, Field> entry : fieldsMap.entrySet()) {
                        Object val = getCellValue(row, entry.getKey().intValue());
                        entity = entity == null ? this.clazz.newInstance() : entity;
                        Field field2 = fieldsMap.get(entry.getKey());
                        Class<?> fieldType = field2.getType();
                        if (String.class == fieldType) {
                            String s = Convert.toStr(val);
                            if (StrUtil.endWith(s, ".0")) {
                                val = StrUtil.subBefore(s, ".0", false);
                            } else {
                                String dateFormat = field2.getAnnotation(Excel.class).dateFormat();
                                val = Validator.isNotEmpty(dateFormat) ? DateUtils.parseDateToStr(dateFormat, (Date) val) : Convert.toStr(val);
                            }
                        } else if ((Integer.TYPE == fieldType || Integer.class == fieldType) && Validator.isNumber(Convert.toStr(val))) {
                            val = Convert.toInt(val);
                        } else if (Long.TYPE == fieldType || Long.class == fieldType) {
                            val = Convert.toLong(val);
                        } else if (Double.TYPE == fieldType || Double.class == fieldType) {
                            val = Convert.toDouble(val);
                        } else if (Float.TYPE == fieldType || Float.class == fieldType) {
                            val = Convert.toFloat(val);
                        } else if (BigDecimal.class == fieldType) {
                            val = Convert.toBigDecimal(val);
                        } else if (Date.class == fieldType) {
                            if (val instanceof String) {
                                val = DateUtils.parseDate(val);
                            } else if (val instanceof Double) {
                                val = DateUtil.getJavaDate(((Double) val).doubleValue());
                            }
                        } else if (Boolean.TYPE == fieldType || Boolean.class == fieldType) {
                            val = Convert.toBool(val, false);
                        }
                        if (Validator.isNotNull(fieldType)) {
                            Excel attr2 = field2.getAnnotation(Excel.class);
                            String propertyName = field2.getName();
                            if (Validator.isNotEmpty(attr2.targetAttr())) {
                                propertyName = field2.getName() + "." + attr2.targetAttr();
                            } else if (Validator.isNotEmpty(attr2.readConverterExp())) {
                                val = reverseByExp(Convert.toStr(val), attr2.readConverterExp(), attr2.separator());
                            } else if (Validator.isNotEmpty(attr2.dictType())) {
                                val = reverseDictByExp(Convert.toStr(val), attr2.dictType(), attr2.separator());
                            }
                            ReflectUtils.invokeSetter(entity, propertyName, val);
                        }
                    }
                    list.add(entity);
                }
            }
        }
        return list;
    }

    /**
     * 导出数据到 Excel 文件。
     */
    public AjaxResult exportExcel(List<T> list, String sheetName) {
        init(list, sheetName, Excel.Type.EXPORT);
        return exportExcel();
    }

    /**
     * 导出模板文件。
     */
    public AjaxResult importTemplateExcel(String sheetName) {
        init(null, sheetName, Excel.Type.IMPORT);
        return exportExcel();
    }

    /**
     * 执行 Excel 导出。
     */
    public AjaxResult exportExcel() {
        OutputStream out = null;
        try {
            try {
                double sheetNo = Math.ceil(this.list.size() / 65536);
                for (int index = 0; index <= sheetNo; index++) {
                    createSheet(sheetNo, index);
                    Row row = this.sheet.createRow(0);
                    int column = 0;
                    for (Object[] os : this.fields) {
                        Excel excel = (Excel) os[1];
                        int i = column;
                        column++;
                        createCell(excel, row, i);
                    }
                    if (Excel.Type.EXPORT.equals(this.type)) {
                        fillExcelData(index, row);
                        addStatisticsRow();
                    }
                }
                String filename = encodingFilename(this.sheetName);
                out = new FileOutputStream(getAbsoluteFile(filename));
                this.wb.write(out);
                AjaxResult ajaxResultSuccess = AjaxResult.success(filename);
                if (this.wb != null) {
                    try {
                        this.wb.close();
                    } catch (IOException e1) {
                        e1.printStackTrace();
                    }
                }
                if (out != null) {
                    try {
                        out.close();
                    } catch (IOException e12) {
                        e12.printStackTrace();
                    }
                }
                return ajaxResultSuccess;
            } catch (Throwable th) {
                if (this.wb != null) {
                    try {
                        this.wb.close();
                    } catch (IOException e13) {
                        e13.printStackTrace();
                    }
                }
                if (out != null) {
                    try {
                        out.close();
                    } catch (IOException e14) {
                        e14.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (Exception e) {
            log.error("导出Excel异常{}", e.getMessage());
            throw new CustomException("导出Excel失败，请联系网站管理员！");
        }
    }

    /**
     * 填充导出数据行。
     */
    public void fillExcelData(int index, Row row) {
        int startNo = index * 65536;
        int endNo = Math.min(startNo + 65536, this.list.size());
        for (int i = startNo; i < endNo; i++) {
            Row row2 = this.sheet.createRow((i + 1) - startNo);
            T vo = this.list.get(i);
            int column = 0;
            for (Object[] os : this.fields) {
                Field field = (Field) os[0];
                Excel excel = (Excel) os[1];
                field.setAccessible(true);
                int i2 = column;
                column++;
                addCell(excel, row2, vo, field, i2);
            }
        }
    }

    private Map<String, CellStyle> createStyles(Workbook wb) {
        Map<String, CellStyle> styles = new HashMap<>();
        CellStyle style = wb.createCellStyle();
        style.setAlignment(HorizontalAlignment.CENTER);
        style.setVerticalAlignment(VerticalAlignment.CENTER);
        style.setBorderRight(BorderStyle.THIN);
        style.setRightBorderColor(IndexedColors.GREY_50_PERCENT.getIndex());
        style.setBorderLeft(BorderStyle.THIN);
        style.setLeftBorderColor(IndexedColors.GREY_50_PERCENT.getIndex());
        style.setBorderTop(BorderStyle.THIN);
        style.setTopBorderColor(IndexedColors.GREY_50_PERCENT.getIndex());
        style.setBorderBottom(BorderStyle.THIN);
        style.setBottomBorderColor(IndexedColors.GREY_50_PERCENT.getIndex());
        Font dataFont = wb.createFont();
        dataFont.setFontName(HSSFFont.FONT_ARIAL);
        dataFont.setFontHeightInPoints((short) 10);
        style.setFont(dataFont);
        styles.put("data", style);
        CellStyle style2 = wb.createCellStyle();
        style2.cloneStyleFrom(styles.get("data"));
        style2.setAlignment(HorizontalAlignment.CENTER);
        style2.setVerticalAlignment(VerticalAlignment.CENTER);
        style2.setFillForegroundColor(IndexedColors.GREY_50_PERCENT.getIndex());
        style2.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        Font headerFont = wb.createFont();
        headerFont.setFontName(HSSFFont.FONT_ARIAL);
        headerFont.setFontHeightInPoints((short) 10);
        headerFont.setBold(true);
        headerFont.setColor(IndexedColors.WHITE.getIndex());
        style2.setFont(headerFont);
        styles.put("header", style2);
        CellStyle style3 = wb.createCellStyle();
        style3.setAlignment(HorizontalAlignment.CENTER);
        style3.setVerticalAlignment(VerticalAlignment.CENTER);
        Font totalFont = wb.createFont();
        totalFont.setFontName(HSSFFont.FONT_ARIAL);
        totalFont.setFontHeightInPoints((short) 10);
        style3.setFont(totalFont);
        styles.put("total", style3);
        CellStyle style4 = wb.createCellStyle();
        style4.cloneStyleFrom(styles.get("data"));
        style4.setAlignment(HorizontalAlignment.LEFT);
        styles.put("data1", style4);
        CellStyle style5 = wb.createCellStyle();
        style5.cloneStyleFrom(styles.get("data"));
        style5.setAlignment(HorizontalAlignment.CENTER);
        styles.put("data2", style5);
        CellStyle style6 = wb.createCellStyle();
        style6.cloneStyleFrom(styles.get("data"));
        style6.setAlignment(HorizontalAlignment.RIGHT);
        styles.put("data3", style6);
        return styles;
    }

    public Cell createCell(Excel attr, Row row, int column) {
        Cell cell = row.createCell(column);
        cell.setCellValue(attr.name());
        setDataValidation(attr, row, column);
        cell.setCellStyle(this.styles.get("header"));
        return cell;
    }

    public void setCellVo(Object value, Excel attr, Cell cell) {
        if (Excel.ColumnType.STRING == attr.cellType()) {
            cell.setCellValue(Validator.isNull(value) ? attr.defaultValue() : value + attr.suffix());
            return;
        }
        if (Excel.ColumnType.NUMERIC == attr.cellType()) {
            if (Validator.isNotNull(value)) {
                cell.setCellValue(StrUtil.contains(Convert.toStr(value), ".") ? Convert.toDouble(value).doubleValue() : Convert.toInt(value).intValue());
            }
        } else if (Excel.ColumnType.IMAGE == attr.cellType()) {
            ClientAnchor anchor = new XSSFClientAnchor(0, 0, 0, 0, (short) cell.getColumnIndex(), cell.getRow().getRowNum(), (short) (cell.getColumnIndex() + 1), cell.getRow().getRowNum() + 1);
            String imagePath = Convert.toStr(value);
            if (Validator.isNotEmpty(imagePath)) {
                byte[] data = ImageUtils.getImage(imagePath);
                getDrawingPatriarch(cell.getSheet()).createPicture(anchor, cell.getSheet().getWorkbook().addPicture(data, getImageType(data)));
            }
        }
    }

    public int getImageType(byte[] value) {
        String type = FileTypeUtils.getFileExtendName(value);
        if (!"JPG".equalsIgnoreCase(type) && "PNG".equalsIgnoreCase(type)) {
            return 6;
        }
        return 5;
    }

    public void setDataValidation(Excel attr, Row row, int column) {
        if (attr.name().indexOf("注：") >= 0) {
            this.sheet.setColumnWidth(column, 6000);
        } else {
            this.sheet.setColumnWidth(column, (int) ((attr.width() + 0.72d) * 256.0d));
        }
        if (Validator.isNotEmpty(attr.prompt())) {
            setXSSFPrompt(this.sheet, "", attr.prompt(), 1, 100, column, column);
        }
        if (attr.combo().length > 0) {
            setXSSFValidation(this.sheet, attr.combo(), 1, 100, column, column);
        }
    }

    public Cell addCell(Excel attr, Row row, T vo, Field field, int column) {
        Cell cell = null;
        try {
            row.setHeight(this.maxHeight);
            if (attr.isExport()) {
                cell = row.createCell(column);
                int align = attr.align().value();
                cell.setCellStyle(this.styles.get("data" + ((align < 1 || align > 3) ? "" : Integer.valueOf(align))));
                Object value = getTargetValue(vo, field, attr);
                String dateFormat = attr.dateFormat();
                String readConverterExp = attr.readConverterExp();
                String separator = attr.separator();
                String dictType = attr.dictType();
                if (Validator.isNotEmpty(dateFormat) && Validator.isNotNull(value)) {
                    cell.setCellValue(DateUtils.parseDateToStr(dateFormat, (Date) value));
                } else if (Validator.isNotEmpty(readConverterExp) && Validator.isNotNull(value)) {
                    cell.setCellValue(convertByExp(Convert.toStr(value), readConverterExp, separator));
                } else if (Validator.isNotEmpty(dictType) && Validator.isNotNull(value)) {
                    cell.setCellValue(convertDictByExp(Convert.toStr(value), dictType, separator));
                } else if ((value instanceof BigDecimal) && -1 != attr.scale()) {
                    cell.setCellValue(((BigDecimal) value).setScale(attr.scale(), attr.roundingMode()).toString());
                } else {
                    setCellVo(value, attr, cell);
                }
                addStatisticsData(Integer.valueOf(column), Convert.toStr(value), attr);
            }
        } catch (Exception e) {
            log.error("导出Excel失败{}", e);
        }
        return cell;
    }

    public void setXSSFPrompt(Sheet sheet, String promptTitle, String promptContent, int firstRow, int endRow, int firstCol, int endCol) {
        DataValidationHelper helper = sheet.getDataValidationHelper();
        DataValidationConstraint constraint = helper.createCustomConstraint("DD1");
        CellRangeAddressList regions = new CellRangeAddressList(firstRow, endRow, firstCol, endCol);
        DataValidation dataValidation = helper.createValidation(constraint, regions);
        dataValidation.createPromptBox(promptTitle, promptContent);
        dataValidation.setShowPromptBox(true);
        sheet.addValidationData(dataValidation);
    }

    public void setXSSFValidation(Sheet sheet, String[] textlist, int firstRow, int endRow, int firstCol, int endCol) {
        DataValidationHelper helper = sheet.getDataValidationHelper();
        DataValidationConstraint constraint = helper.createExplicitListConstraint(textlist);
        CellRangeAddressList regions = new CellRangeAddressList(firstRow, endRow, firstCol, endCol);
        DataValidation dataValidation = helper.createValidation(constraint, regions);
        if (dataValidation instanceof XSSFDataValidation) {
            dataValidation.setSuppressDropDownArrow(true);
            dataValidation.setShowErrorBox(true);
        } else {
            dataValidation.setSuppressDropDownArrow(false);
        }
        sheet.addValidationData(dataValidation);
    }

    private void addStatisticsData(Integer index, String text, Excel entity) {
        if (entity != null && entity.isStatistics()) {
            Double temp = Double.valueOf(0.0d);
            if (!this.statistics.containsKey(index)) {
                this.statistics.put(index, temp);
            }
            try {
                temp = Double.valueOf(text);
            } catch (NumberFormatException e) {
            }
            this.statistics.put(index, Double.valueOf(this.statistics.get(index).doubleValue() + temp.doubleValue()));
        }
    }

    /**
     * 生成统计合计行。
     */
    public void addStatisticsRow() {
        if (this.statistics.size() > 0) {
            Row row = this.sheet.createRow(this.sheet.getLastRowNum() + 1);
            Set<Integer> keys = this.statistics.keySet();
            Cell cell = row.createCell(0);
            cell.setCellStyle(this.styles.get("total"));
            cell.setCellValue("合计");
            for (Integer key : keys) {
                Cell cell2 = row.createCell(key.intValue());
                cell2.setCellStyle(this.styles.get("total"));
                cell2.setCellValue(DOUBLE_FORMAT.format(this.statistics.get(key)));
            }
            this.statistics.clear();
        }
    }

    /**
     * 生成导出文件名。
     */
    public String encodingFilename(String filename) {
        return UUID.randomUUID() + "_" + filename + ".xlsx";
    }

    /**
     * 获取导出文件保存路径。
     */
    public String getAbsoluteFile(String filename) {
        String downloadPath = FileConfig.getUploadPath();
        File desc = new File(downloadPath);
        if (!desc.getParentFile().exists()) {
            desc.getParentFile().mkdirs();
        }
        return downloadPath;
    }

    private Object getTargetValue(T vo, Field field, Excel excel) throws Exception {
        Object o = field.get(vo);
        if (Validator.isNotEmpty(excel.targetAttr())) {
            String target = excel.targetAttr();
            if (target.contains(".")) {
                String[] targets = target.split("[.]");
                for (String name : targets) {
                    o = getValue(o, name);
                }
            } else {
                o = getValue(o, target);
            }
        }
        return o;
    }

    private Object getValue(Object o, String name) throws Exception {
        if (Validator.isNotNull(o) && Validator.isNotEmpty(name)) {
            Class<?> clazz = o.getClass();
            Field field = clazz.getDeclaredField(name);
            field.setAccessible(true);
            o = field.get(o);
        }
        return o;
    }

    private void createExcelField() {
        this.fields = new ArrayList();
        List<Field> tempFields = new ArrayList<>();
        tempFields.addAll(Arrays.asList(this.clazz.getSuperclass().getDeclaredFields()));
        tempFields.addAll(Arrays.asList(this.clazz.getDeclaredFields()));
        for (Field field : tempFields) {
            if (field.isAnnotationPresent(Excel.class)) {
                putToField(field, field.getAnnotation(Excel.class));
            }
            if (field.isAnnotationPresent(Excels.class)) {
                Excels attrs = field.getAnnotation(Excels.class);
                Excel[] excels = attrs.value();
                for (Excel excel : excels) {
                    putToField(field, excel);
                }
            }
        }
        this.fields = this.fields.stream().sorted(Comparator.comparing(objects -> {
            return Integer.valueOf(((Excel) objects[1]).sort());
        })).collect(Collectors.toList());
        this.maxHeight = getRowHeight();
    }

    /**
     * 获取行高。
     */
    public short getRowHeight() {
        double maxHeight = 0.0d;
        for (Object[] os : this.fields) {
            Excel excel = (Excel) os[1];
            maxHeight = maxHeight > excel.height() ? maxHeight : excel.height();
        }
        return (short) (maxHeight * 20.0d);
    }

    private void putToField(Field field, Excel attr) {
        if (attr != null) {
            if (attr.type() == Excel.Type.ALL || attr.type() == this.type) {
                this.fields.add(new Object[]{field, attr});
            }
        }
    }

    /**
     * 创建工作簿。
     */
    public void createWorkbook() {
        this.wb = new SXSSFWorkbook(500);
    }

    /**
     * 创建工作表。
     */
    public void createSheet(double sheetNo, int index) {
        this.sheet = this.wb.createSheet();
        this.styles = createStyles(this.wb);
        if (sheetNo == 0.0d) {
            this.wb.setSheetName(index, this.sheetName);
        } else {
            this.wb.setSheetName(index, this.sheetName + index);
        }
    }

    /**
     * 读取单元格值。
     */
    public Object getCellValue(Row row, int column) {
        if (row == null) {
            return row;
        }
        Object val = "";
        try {
            Cell cell = row.getCell(column);
            if (Validator.isNotNull(cell)) {
                if (cell.getCellType() == CellType.NUMERIC || cell.getCellType() == CellType.FORMULA) {
                    Object val2 = Double.valueOf(cell.getNumericCellValue());
                    val = DateUtil.isCellDateFormatted(cell) ? DateUtil.getJavaDate(((Double) val2).doubleValue()) : ((Double) val2).doubleValue() % 1.0d != 0.0d ? new BigDecimal(val2.toString()) : new DecimalFormat("0").format(val2);
                } else if (cell.getCellType() == CellType.STRING) {
                    val = cell.getStringCellValue();
                } else if (cell.getCellType() == CellType.BOOLEAN) {
                    val = Boolean.valueOf(cell.getBooleanCellValue());
                } else if (cell.getCellType() == CellType.ERROR) {
                    val = Byte.valueOf(cell.getErrorCellValue());
                }
            }
            return val;
        } catch (Exception e) {
            return val;
        }
    }
}
