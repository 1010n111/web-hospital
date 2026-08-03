<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="80px">


      <el-form-item label="费用类别">
        <el-select v-model="queryParams.payType" placeholder="费用类别" clearable size="small">
          <el-option
            v-for="dict in payTypeOptions"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="支付方式">
        <el-select v-model="queryParams.payModel" placeholder="支付方式" clearable size="small">
          <el-option
            v-for="dict in payModelOptions"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="就诊人">
        <el-input
          v-model="queryParams.name"
          placeholder="就诊人"
          clearable
          size="small"
        />
      </el-form-item>

      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="缴费订单号" align="center" prop="outTradeNo" width="280"/>
      <el-table-column label="就诊人" align="center" prop="name"/>
      <el-table-column label="费用类别" align="center" prop="payType" :formatter="payTypeFormat"/>
      <el-table-column label="缴费方式" align="center" prop="payModel" :formatter="payModelFormat"/>
      <el-table-column label="缴费金额" align="center" prop="payAmount"/>
      <el-table-column label="缴费时间" align="center" prop="payTime" width="180"/>
      <el-table-column label="缴费完成时间" align="center" prop="endTime" width="180"/>
      <el-table-column label="缴费状态" align="center" prop="payState">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.payState == 0">缴费中</el-tag>
          <el-tag v-if="scope.row.payState ==1" type="success">已缴费</el-tag>
          <el-tag v-if="scope.row.payState ==2" type="success">缴费失败</el-tag>
          <el-tag v-if="scope.row.payState ==3" type="success">已超时</el-tag>
          <el-tag v-if="scope.row.payState ==4" type="success">已退款</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="同步状态" align="center" prop="syncStatus">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.syncStatus == 1">待同步</el-tag>
          <el-tag v-if="scope.row.syncStatus ==2" type="success">同步成功</el-tag>
          <el-tag v-if="scope.row.syncStatus ==3" type="danger">同步失败</el-tag>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />
  </div>
</template>

<script>
  import {list} from '@/api/pay-record'

  export default {
    name: 'PayRecord',
    data() {
      return {
        // 遮罩层
        loading: true,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        list: [],
        // 状态数据字典
        //支付状态:0-支付中；1-已完成；2-支付失败；3-已超时 4：已退款
        payStatusMaps: {
          0: '未支付',
          1: '支付完成',
          2: '支付失败',
          3: '支付超时',
          4: '支付退款'
        },
        //门诊缴费
        payTypeOptions: [
          {value: 1, label: '门诊缴费'},
          {value: 2, label: '住院预缴费'},
          {value: 3, label: '挂号缴费'},
          {value: 4, label: '体检缴费'},
        ],
        //0-微信，1-支付宝 2-现金 3-医保卡
        payModelOptions: [
          {value: 0, label: '微信'},
          {value: 1, label: '支付宝'},
          {value: 2, label: '现金'},
          {value: 3, label: '医保卡'},
        ],
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          name: undefined,
          payType: undefined,
          payModel: undefined
        }
      }
    },
    created() {
      this.getList()
    },
    methods: {
      payTypeFormat(row, column) {
        let label = undefined;
        this.payTypeOptions.forEach(item => {
          if (item.value == row.payType) {
            label = item.label
          }
        })
        return label
      },
      payModelFormat(row) {
        let label = undefined;
        this.payModelOptions.forEach(item => {
          if (item.value == row.payModel) {
            label = item.label
          }
        })
        return label
      },
      getList() {
        this.loading = true
        list(this.queryParams).then(response => {
          this.list = response.rows
          this.total = response.total
          this.loading = false
        })
      },
      reset() {
        this.queryParams = {
          pageNum: 1,
          pageSize: 10,
          payType: undefined,
          payModel: undefined,
          patientName: undefined
        }
      },
      /** 搜索按钮操作 */
      handleQuery() {
        this.getList()
      },
      /** 重置按钮操作 */
      resetQuery() {
        this.reset()
        this.resetForm('queryForm')
        this.handleQuery()
      }
    }
  }
</script>
