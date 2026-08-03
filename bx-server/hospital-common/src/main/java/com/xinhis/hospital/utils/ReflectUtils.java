package com.xinhis.hospital.utils;

import cn.hutool.core.convert.Convert;
import org.apache.commons.lang3.Validate;
import org.apache.poi.ss.usermodel.DateUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.lang.reflect.*;
import java.util.Date;

/**
 * 反射访问工具，仅用于框架内部对象操作；日志只输出类/方法元数据。
 */
public class ReflectUtils {
    private static final String SETTER_PREFIX = "set";
    private static final String GETTER_PREFIX = "get";
    private static final String CGLIB_CLASS_SEPARATOR = "$$";
    private static final Logger logger = LoggerFactory.getLogger(ReflectUtils.class);

    /** 读取嵌套属性值。 */
    public static <E> E invokeGetter(Object obj, String str) {
        Object objInvokeMethod = obj;
        for (String str2 : org.apache.commons.lang3.StringUtils.split(str, ".")) {
            objInvokeMethod = invokeMethod(objInvokeMethod, "get" + org.apache.commons.lang3.StringUtils.capitalize(str2), new Class[0], new Object[0]);
        }
        return (E) objInvokeMethod;
    }

    /** 写入嵌套属性值。 */
    public static <E> void invokeSetter(Object obj, String propertyName, E value) {
        Object object = obj;
        String[] names = org.apache.commons.lang3.StringUtils.split(propertyName, ".");
        for (int i = 0; i < names.length; i++) {
            if (i < names.length - 1) {
                String getterMethodName = "get" + org.apache.commons.lang3.StringUtils.capitalize(names[i]);
                object = invokeMethod(object, getterMethodName, new Class[0], new Object[0]);
            } else {
                String setterMethodName = "set" + org.apache.commons.lang3.StringUtils.capitalize(names[i]);
                invokeMethodByName(object, setterMethodName, new Object[]{value});
            }
        }
    }

    /** 直接读取字段值，找不到时返回 null。 */
    public static <E> E getFieldValue(Object obj, String str) {
        Field accessibleField = getAccessibleField(obj, str);
        if (accessibleField == null) {
            logger.debug("在 [" + obj.getClass() + "] 中，没有找到 [" + str + "] 字段 ");
            return null;
        }
        Object obj2 = null;
        try {
            obj2 = accessibleField.get(obj);
        } catch (IllegalAccessException e) {
            logger.error("不可能抛出的异常{}", e.getMessage());
        }
        return (E) obj2;
    }

    /** 直接写入字段值，找不到时忽略。 */
    public static <E> void setFieldValue(final Object obj, final String fieldName, final E value) {
        Field field = getAccessibleField(obj, fieldName);
        if (field == null) {
            logger.debug("在 [" + obj.getClass() + "] 中，没有找到 [" + fieldName + "] 字段 ");
            return;
        }
        try {
            field.set(obj, value);
        } catch (IllegalAccessException e) {
            logger.error("不可能抛出的异常: {}", e.getMessage());
        }
    }

    /** 按方法名和参数类型调用方法。 */
    public static <E> E invokeMethod(Object obj, String str, Class<?>[] clsArr, Object[] objArr) {
        if (obj == null || str == null) {
            return null;
        }
        Method accessibleMethod = getAccessibleMethod(obj, str, clsArr);
        if (accessibleMethod == null) {
            logger.debug("在 [" + obj.getClass() + "] 中，没有找到 [" + str + "] 方法 ");
            return null;
        }
        try {
            return (E) accessibleMethod.invoke(obj, objArr);
        } catch (Exception e) {
            throw convertReflectionExceptionToUnchecked("method: " + accessibleMethod + ", obj: " + obj + ", args: " + objArr, e);
        }
    }

    /** 按方法名和参数个数调用方法。 */
    public static <E> E invokeMethodByName(Object obj, String str, Object[] objArr) {
        Method accessibleMethodByName = getAccessibleMethodByName(obj, str, objArr.length);
        if (accessibleMethodByName == null) {
            logger.debug("在 [" + obj.getClass() + "] 中，没有找到 [" + str + "] 方法 ");
            return null;
        }
        try {
            Class<?>[] parameterTypes = accessibleMethodByName.getParameterTypes();
            for (int i = 0; i < parameterTypes.length; i++) {
                if (objArr[i] != null && !objArr[i].getClass().equals(parameterTypes[i])) {
                    if (parameterTypes[i] == String.class) {
                        objArr[i] = Convert.toStr(objArr[i]);
                        if (org.apache.commons.lang3.StringUtils.endsWith((String) objArr[i], ".0")) {
                            objArr[i] = org.apache.commons.lang3.StringUtils.substringBefore((String) objArr[i], ".0");
                        }
                    } else if (parameterTypes[i] == Integer.class) {
                        objArr[i] = Convert.toInt(objArr[i]);
                    } else if (parameterTypes[i] == Long.class) {
                        objArr[i] = Convert.toLong(objArr[i]);
                    } else if (parameterTypes[i] == Double.class) {
                        objArr[i] = Convert.toDouble(objArr[i]);
                    } else if (parameterTypes[i] == Float.class) {
                        objArr[i] = Convert.toFloat(objArr[i]);
                    } else if (parameterTypes[i] == Date.class) {
                        if (objArr[i] instanceof String) {
                            objArr[i] = DateUtils.parseDate(objArr[i]);
                        } else {
                            objArr[i] = DateUtil.getJavaDate(((Double) objArr[i]).doubleValue());
                        }
                    } else if (parameterTypes[i] == Boolean.TYPE || parameterTypes[i] == Boolean.class) {
                        objArr[i] = Convert.toBool(objArr[i]);
                    }
                }
            }
            return (E) accessibleMethodByName.invoke(obj, objArr);
        } catch (Exception e) {
            throw convertReflectionExceptionToUnchecked("method: " + accessibleMethodByName + ", obj: " + obj + ", args: " + objArr, e);
        }
    }

    /** 查找并开放字段访问权限。 */
    public static Field getAccessibleField(final Object obj, final String fieldName) {
        if (obj == null) {
            return null;
        }
        Validate.notBlank(fieldName, "fieldName can't be blank");
        Class<?> superclass = obj.getClass();
        while (true) {
            Class<?> superClass = superclass;
            if (superClass != Object.class) {
                try {
                    Field field = superClass.getDeclaredField(fieldName);
                    makeAccessible(field);
                    return field;
                } catch (NoSuchFieldException e) {
                    superclass = superClass.getSuperclass();
                }
            } else {
                return null;
            }
        }
    }

    /** 查找并开放方法访问权限。 */
    public static Method getAccessibleMethod(final Object obj, final String methodName, final Class<?>... parameterTypes) {
        if (obj == null) {
            return null;
        }
        Validate.notBlank(methodName, "methodName can't be blank");
        Class<?> superclass = obj.getClass();
        while (true) {
            Class<?> searchType = superclass;
            if (searchType != Object.class) {
                try {
                    Method method = searchType.getDeclaredMethod(methodName, parameterTypes);
                    makeAccessible(method);
                    return method;
                } catch (NoSuchMethodException e) {
                    superclass = searchType.getSuperclass();
                }
            } else {
                return null;
            }
        }
    }

    /** 按名称和参数个数查找并开放方法访问权限。 */
    public static Method getAccessibleMethodByName(final Object obj, final String methodName, int argsNum) {
        if (obj == null) {
            return null;
        }
        Validate.notBlank(methodName, "methodName can't be blank");
        Class<?> superclass = obj.getClass();
        while (true) {
            Class<?> searchType = superclass;
            if (searchType != Object.class) {
                Method[] methods = searchType.getDeclaredMethods();
                for (Method method : methods) {
                    if (method.getName().equals(methodName) && method.getParameterTypes().length == argsNum) {
                        makeAccessible(method);
                        return method;
                    }
                }
                superclass = searchType.getSuperclass();
            } else {
                return null;
            }
        }
    }

    /** 开放方法访问权限。 */
    public static void makeAccessible(Method method) {
        if ((!Modifier.isPublic(method.getModifiers()) || !Modifier.isPublic(method.getDeclaringClass().getModifiers())) && !method.isAccessible()) {
            method.setAccessible(true);
        }
    }

    /** 开放字段访问权限。 */
    public static void makeAccessible(Field field) {
        if ((!Modifier.isPublic(field.getModifiers()) || !Modifier.isPublic(field.getDeclaringClass().getModifiers()) || Modifier.isFinal(field.getModifiers())) && !field.isAccessible()) {
            field.setAccessible(true);
        }
    }

    /** 获取泛型父类的实际类型。 */
    public static <T> Class<T> getClassGenricType(final Class clazz) {
        return getClassGenricType(clazz, 0);
    }

    /** 获取泛型父类指定位置的实际类型。 */
    public static Class getClassGenricType(final Class clazz, final int index) {
        Type genType = clazz.getGenericSuperclass();
        if (!(genType instanceof ParameterizedType)) {
            logger.debug(clazz.getSimpleName() + "'s superclass not ParameterizedType");
            return Object.class;
        }
        Type[] params = ((ParameterizedType) genType).getActualTypeArguments();
        if (index >= params.length || index < 0) {
            logger.debug("Index: " + index + ", Size of " + clazz.getSimpleName() + "'s Parameterized Type: " + params.length);
            return Object.class;
        }
        if (!(params[index] instanceof Class)) {
            logger.debug(clazz.getSimpleName() + " not set the actual class on superclass generic parameter");
            return Object.class;
        }
        return (Class) params[index];
    }

    /** 获取用户真实类，去除 CGLIB 代理层。 */
    public static Class<?> getUserClass(Object instance) {
        Class<?> superClass;
        if (instance == null) {
            throw new RuntimeException("Instance must not be null");
        }
        Class<?> cls = instance.getClass();
        if (cls != null && cls.getName().contains("$$") && (superClass = cls.getSuperclass()) != null && !Object.class.equals(superClass)) {
            return superClass;
        }
        return cls;
    }

    /** 将反射异常转换为运行时异常。 */
    public static RuntimeException convertReflectionExceptionToUnchecked(String msg, Exception e) {
        if ((e instanceof IllegalAccessException) || (e instanceof IllegalArgumentException) || (e instanceof NoSuchMethodException)) {
            return new IllegalArgumentException(msg, e);
        }
        if (e instanceof InvocationTargetException) {
            return new RuntimeException(msg, ((InvocationTargetException) e).getTargetException());
        }
        return new RuntimeException(msg, e);
    }
}
