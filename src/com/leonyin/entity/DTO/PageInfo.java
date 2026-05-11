package com.leonyin.entity.DTO;

import java.util.List;

/**
 * 分页信息封装类
 * @param <T> 数据类型
 */
public class PageInfo<T> {
    private int pageNum;     // 当前页码
    private int pageSize;    // 每页显示数量
    private long total;      // 总记录数
    private int pages;       // 总页数
    private List<T> list;    // 当前页数据列表
    private boolean hasPreviousPage; // 是否有上一页
    private boolean hasNextPage;     // 是否有下一页

    public PageInfo() {
    }

    public PageInfo(int pageNum, int pageSize, long total, List<T> list) {
        this.pageNum = pageNum;
        this.pageSize = pageSize;
        this.total = total;
        this.list = list;
        this.pages = (int) Math.ceil((double) total / pageSize);
        this.hasPreviousPage = pageNum > 1;
        this.hasNextPage = pageNum < pages;
    }

    // Getters and Setters
    public int getPageNum() {
        return pageNum;
    }

    public void setPageNum(int pageNum) {
        this.pageNum = pageNum;
    }

    public int getPageSize() {
        return pageSize;
    }

    public void setPageSize(int pageSize) {
        this.pageSize = pageSize;
    }

    public long getTotal() {
        return total;
    }

    public void setTotal(long total) {
        this.total = total;
        // 当设置总记录数时，自动计算总页数
        this.pages = (int) Math.ceil((double) total / pageSize);
        // 更新是否有上一页/下一页的状态
        this.hasPreviousPage = pageNum > 1;
        this.hasNextPage = pageNum < pages;
    }

    public int getPages() {
        return pages;
    }

    public void setPages(int pages) {
        this.pages = pages;
    }

    public List<T> getList() {
        return list;
    }

    public void setList(List<T> list) {
        this.list = list;
    }

    public boolean isHasPreviousPage() {
        return hasPreviousPage;
    }

    public void setHasPreviousPage(boolean hasPreviousPage) {
        this.hasPreviousPage = hasPreviousPage;
    }

    public boolean isHasNextPage() {
        return hasNextPage;
    }

    public void setHasNextPage(boolean hasNextPage) {
        this.hasNextPage = hasNextPage;
    }

    /**
     * 获取当前页第一条数据在总数据中的位置(从0开始)
     */
    public int getStartRow() {
        return (pageNum - 1) * pageSize;
    }

    /**
     * 获取当前页最后一条数据在总数据中的位置(从0开始)
     */
    public int getEndRow() {
        return Math.min(pageNum * pageSize, (int) total) - 1;
    }

    @Override
    public String toString() {
        return "PageInfo{" +
                "pageNum=" + pageNum +
                ", pageSize=" + pageSize +
                ", total=" + total +
                ", pages=" + pages +
                ", list=" + list +
                ", hasPreviousPage=" + hasPreviousPage +
                ", hasNextPage=" + hasNextPage +
                '}';
    }
}
