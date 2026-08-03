package com.hospital.server.utils;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.BoundSetOperations;
import org.springframework.data.redis.core.HashOperations;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.ValueOperations;
import org.springframework.stereotype.Component;

import java.util.*;
import java.util.concurrent.TimeUnit;

/**
 * Redis 缓存访问工具，键值操作不记录敏感内容。
 */
@Component
public class RedisCache {

    @Autowired
    public RedisTemplate redisTemplate;

    /** 写入普通缓存对象，不记录值内容。 */
    public <T> void setCacheObject(final String key, final T value) {
        this.redisTemplate.opsForValue().set(key, value);
    }

    /** 写入普通缓存对象，并按调用方传入单位设置过期时间。 */
    public <T> void setCacheObject(final String key, final T value, final Integer timeout, final TimeUnit timeUnit) {
        this.redisTemplate.opsForValue().set(key, value, timeout.intValue(), timeUnit);
    }

    /** 设置缓存过期时间。 */
    public boolean expire(final String key, final long timeout) {
        return expire(key, timeout, TimeUnit.SECONDS);
    }

    /** 设置缓存过期时间。 */
    public boolean expire(final String key, final long timeout, final TimeUnit unit) {
        return this.redisTemplate.expire(key, timeout, unit).booleanValue();
    }

    /** 获取普通缓存对象。 */
    public <T> T getCacheObject(final String key) {
        ValueOperations<String, T> operation = this.redisTemplate.opsForValue();
        return operation.get(key);
    }

    /** 删除单个缓存 key。 */
    public boolean deleteObject(final String key) {
        return this.redisTemplate.delete(key).booleanValue();
    }

    /** 批量删除缓存 key。 */
    public long deleteObject(final Collection collection) {
        return this.redisTemplate.delete(collection).longValue();
    }

    /** 写入列表缓存。 */
    public <T> long setCacheList(final String key, final List<T> dataList) {
        Long count = this.redisTemplate.opsForList().rightPushAll(key, dataList);
        if (count == null) {
            return 0L;
        }
        return count.longValue();
    }

    /** 追加列表缓存元素。 */
    public <T> long addCacheList(final String key, final T data) {
        Long count = this.redisTemplate.opsForList().rightPush(key, data);
        if (count == null) {
            return 0L;
        }
        return count.longValue();
    }

    /** 弹出列表左侧元素。 */
    public void popList(final String key) {
        this.redisTemplate.opsForList().leftPop(key);
    }

    /** 获取列表缓存。 */
    public <T> List<T> getCacheList(final String key) {
        return this.redisTemplate.opsForList().range(key, 0L, -1L);
    }

    /** 写入集合缓存。 */
    public <T> BoundSetOperations<String, T> setCacheSet(String str, Set<T> set) {
        BoundSetOperations<String, T> boundSetOperations = this.redisTemplate.boundSetOps(str);
        Iterator<T> it = set.iterator();
        while (it.hasNext()) {
            boundSetOperations.add(it.next());
        }
        return boundSetOperations;
    }

    /** 获取集合缓存。 */
    public <T> Set<T> getCacheSet(final String key) {
        return this.redisTemplate.opsForSet().members(key);
    }

    /** 写入 Hash 缓存。 */
    public <T> void setCacheMap(final String key, final Map<String, T> dataMap) {
        if (dataMap != null) {
            this.redisTemplate.opsForHash().putAll(key, dataMap);
        }
    }

    /** 获取 Hash 缓存。 */
    public <T> Map<String, T> getCacheMap(final String key) {
        return this.redisTemplate.opsForHash().entries(key);
    }

    /** 写入 Hash 单个字段。 */
    public <T> void setCacheMapValue(final String key, final String hKey, final T value) {
        this.redisTemplate.opsForHash().put(key, hKey, value);
    }

    /** 获取 Hash 单个字段。 */
    public <T> T getCacheMapValue(final String key, final String hKey) {
        HashOperations<String, String, T> opsForHash = this.redisTemplate.opsForHash();
        return opsForHash.get(key, hKey);
    }

    /** 批量获取 Hash 字段。 */
    public <T> List<T> getMultiCacheMapValue(final String key, final Collection<Object> hKeys) {
        return this.redisTemplate.opsForHash().multiGet(key, hKeys);
    }

    /** 按模式查询 key，调用方需避免暴露完整敏感 key。 */
    public Collection<String> keys(final String pattern) {
        return this.redisTemplate.keys(pattern);
    }
}
