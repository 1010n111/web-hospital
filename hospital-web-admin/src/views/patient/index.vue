<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="80px">

      <el-form-item label="昵称/姓名">
        <el-input
          v-model="queryParams.name"
          placeholder="昵称/姓名"
          clearable
          size="small"
        />
      </el-form-item>

      <el-form-item label="手机号码">
        <el-input
          v-model="queryParams.mobile"
          placeholder="手机号码"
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
      <el-table-column label="ID" align="center" prop="id" width="50"/>
      <el-table-column label="用户ID" align="center" prop="userId" width="80"/>
      <el-table-column label="昵称" align="center" prop="nickname" width="135"/>
      <el-table-column label="姓名" align="center" prop="name" width="120"/>
      <el-table-column label="证件类型" align="center" prop="cardType">
        <template slot-scope="scope">
          {{ cardTypeMaps[scope.row.cardType] }}
        </template>
      </el-table-column>
      <el-table-column label="证件号" align="center" prop="cardNo" width="180"/>
      <el-table-column label="手机号码" align="center" prop="mobile" width="110"/>
      <el-table-column label="性别" align="center" prop="sex">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.sex == 0" type="success">男</el-tag>
          <el-tag v-if="scope.row.sex ==1" type="danger">女</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="婚姻状况" align="center" prop="maritalStatus">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.maritalStatus == 0" type="success">未婚</el-tag>
          <el-tag v-if="scope.row.maritalStatus ==1" type="danger">已婚</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="电子邮件" align="center" prop="email" width="185"/>
      <el-table-column label="地址" align="center" prop="address" :show-overflow-tooltip="true"/>
      <el-table-column label="是否默认" align="center" prop="isDefault">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.isDefault == 0" type="success">否</el-tag>
          <el-tag v-if="scope.row.isDefault ==1" type="danger">是</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="是否删除" align="center" prop="isDelete">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.isDelete == 0" type="success">否</el-tag>
          <el-tag v-if="scope.row.isDelete ==1" type="danger">是</el-tag>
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
import {list} from '@/api/patient'

export default {
  name: 'Patient',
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
      statusOptions: [
        {
          value: 0,
          label: '启用'
        },
        {
          value: 1,
          label: '禁用'
        }
      ],
      //证件类型：1:身份证  2：港澳居民身份证 3：护照 4：军官证 5：台湾通行证 6：港澳通行证 7：出生医学证明
      cardTypeMaps: {
        1: '身份证',
        2: '港澳居民身份证',
        3: '护照',
        4: '军官证',
        5: '台湾通行证',
        6: '港澳通行证',
        7: '出生医学证明',
      },
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        name: undefined,
        mobile: undefined
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询岗位列表 */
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
        name: undefined,
        mobile: undefined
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

<style>
.photo {
  width: 80px;
  height: 80px;
  display: block;
  border-radius: 50%;
}
</style>
