#ifndef FAT16_H
#define FAT16_H
#include "typedef.h"
typedef struct __attribute__((packed))
{
	u8_t	jmp[3];
	char	oem[8];
	u16_t	bytes_per_sector;
	u8_t	sectors_per_cluster;
	u16_t	reserved_sectors;
	u8_t	fat_copies;
	u16_t	root_dir_entries;
	u16_t	total_sectors_16;
	u8_t	media_descriptor;
	u16_t	sectors_per_fat;
	u16_t	sectors_per_track;
	u16_t	heads;
	u32_t	hidden_sectors;
	u32_t	total_sectors_32;
} fat16_bpb_t;
typedef struct __attribute((packed))
{
	char	name[8];
	char	ext[3];
	u8_t	attr;
	u8_t	reserved;
	u8_t	create_time_tenth;
	u16_t	create_time;
	u16_t	create_date;
	u16_t	access_date;
	u16_t	first_cluster_high;
	u16_t	write_time;
	u16_t	write_date;
	u16_t	first_cluster;
	u32_t	file_size;
} fat16_dir_entry_t;
typedef struct
{
	u32_t 	fat_start_lba;
	u32_t	root_dir_start_lba;
	u32_t	data_start_lba;
	u16_t	root_dir_sectors;
	u8_t	sectors_per_cluster;
} fat16_fs_t;
typedef struct
{
	u16_t 	first_cluster;
	u16_t	current_cluster;
	u32_t	file_size;
	u32_t	position;
} fat16_file_t;
bool_t fat16_mount(fat16_fs_t *fs, u32_t partition_lba);
bool_t fat16_open(fat16_fs_t *fs, fat16_file_t *file, const char *filename_8_3);
i32_t fat16_read(fat16_fs_t *fs, fat16_file_t, void *buf, u32_t bytes_to_read);
#endif
