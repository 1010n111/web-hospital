package com.hospital.server.utils;

import java.util.Comparator;

/**
 * 字符串字典序比较器。
 */
public class StringComparator implements Comparator<String> {
    @Override // java.util.Comparator
    public int compare(String o1, String o2) {
        return o1.compareTo(o2);
    }
}
