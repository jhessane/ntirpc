#ifndef COMPAT_SYS_CDEFS_H
#define COMPAT_SYS_CDEFS_H


/*
 * Should probably not be here but cdefs.h is included nearly everywhere, so we
 * can use it to define some global things
 */

#ifdef __sun

//#define _XOPEN_SOURCE 600
//#define __EXTENSIONS
#undef sun

#endif /* _sun */

#endif /* COMPAT_SYS_CDEFS_H */
