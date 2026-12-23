Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054577;
	b=mNHCeQaNwEQVLL4oFMcAKJDN3qSSUDrhzblvFIzYng86XIO9E1bAQ7lhYnxGoZh5E4Fi
	 Txw9cPI7CvBgciMEKIwA/QrBWQtRbcRK3DJoQWsrX+Me+RwKgIfvGyoHS1DAVFP/gbFJq
	 qNvhIynwxdeG3dexOzOM9UfUqGVlV8HA2IzXWfBBzGuXnzHX7ZBTUwgCPwLDDZxF/XP3c
	 sQFNm/tnWSOtJJTjDMq4kd307Xo/L2l+Kc6PFxPVI3IEhY93XEP7Iy6lYhwmkfrzVsSfY
	 bdXpteMjQGMRgTTYYuwoOnhxXy4zIRzLgKgsBD/R2IoGtCa2V35+7bG8phCR8ATrhOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aUJw624DJOsL6k9u9zNdxLCZdYlPsivJ16qTsN6Ik5w=;
	b=D8KGQZrwEI8a+l7WmhpkbzdYwcF1IpA8o5AekfKIq/eixtoEqSNFae6yyStA5h8F+XO+
	 RKrGORTxflnatEKECx9NJjN+3UXfMKiBxRf8sO/WYgkbfdlz7XQvDisP6qhgrxUW+zi/t
	 TbJqZSkP+syiItQ7iHKdKNUWgr5GivfB0vNTNj2vx/X+xR8H3Z3F039PSmyV2Lbhj3G9n
	 2uen5e/9dKa671/4NsOrunjsDoEv5vvSsKZQcLr2Kc4gm9/2+9uwckmvAHtoTITN3FebF
	 SIiSIS+5KFGAkKqKAOsj8pgYNk03rwDiHBhrhVjsaMC++ayHhuvWJSdXfMU0OpH0aLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nixSaH/N";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3B6606A31A
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 19:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nixSaH/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798054578; x=1829590578;
  h=date:from:to:cc:subject:message-id;
  bh=aUJw624DJOsL6k9u9zNdxLCZdYlPsivJ16qTsN6Ik5w=;
  b=nixSaH/N4kBUHXDBKksBFK9hQpnPF35PQjJnoUetTzrWpJGdI4YyTjVA
   yASZ857JbLNUt+/vPmNHZTbwQyqV13NgLGnrwQhU4O9+t52r0gHDJCqms
   QlbyhLC2Ffx+oo2tkQSc4/0KqfhcRZxHtQRxMYA+2LWreSH35eCFdA0p4
   w+E77NSOVsvfwTJUhVZrsKuV47gX3juSF4tygvqWsjAPe3E/6H+P/2eTV
   rccGurs0WVkBNY/D6sRpSXGSzprkFsAS0gZArrHApZh0W63n7g/UW8bAR
   MJKDmH+79ONjydsPRaPQNN5Jwb0hj8zxgNITZrQY9BOFt6V0v27v+PKon
   w==;
X-CSE-ConnectionGUID: b7C3cZs2SFuij0ruXx3z5A==
X-CSE-MsgGUID: ncdNs7PLQYWcdEIowmx6Lg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7059704"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7059704"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:36:17 -0800
X-CSE-ConnectionGUID: 55LGdswxS06jWvnG0V0tiQ==
X-CSE-MsgGUID: ciY+QSPRRXmK9Cztrr9L4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19527519"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 11:36:14 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgS8C-000000006vr-30TU;
	Wed, 23 Dec 2026 19:36:12 +0000
Date: Thu, 24 Dec 2026 03:35:16 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-7.6] BUILD SUCCESS
 9fabb76e333cde72b4b6de9ec15369399e1e3b1f
Message-ID: <20261224033516.KUVBG5eE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git for-7.6
branch HEAD: 9fabb76e333cde72b4b6de9ec15369399e1e3b1f  cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()

elapsed time: 1493m

configs tested: 332
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha       randconfig-r2310-20261223    clang-24   sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-13.5.0
arc          randconfig-2001-20261223    gcc-13.5.0
arc          randconfig-2002-20261223    gcc-13.5.0
arc          randconfig-2003-20261223    gcc-13.5.0
arc          randconfig-2004-20261223    gcc-13.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2006-20261223    gcc-10.5.0
arc          randconfig-2007-20261223    gcc-10.5.0
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
arc         randconfig-r2103-20261223    clang-17   cocci
arc         randconfig-r2110-20261223    gcc-15.3.0 cocci
arc         randconfig-r2301-20261223    gcc-8.5.0  sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2006-20261223    gcc-10.5.0
arm          randconfig-2200-20261223    clang-24   smatch
arm         randconfig-r2101-20261223    clang-24   cocci
arm         randconfig-r2107-20261223    gcc-15.3.0 cocci
arm         randconfig-r2108-20261223    gcc-16.2.0 cocci
arm         randconfig-r2111-20261223    gcc-16.2.0 cocci
arm         randconfig-r2308-20261223    clang-24   sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2003-20261223    gcc-13.5.0
arm64        randconfig-2004-20261223    gcc-13.5.0
arm64        randconfig-2005-20261223    gcc-13.5.0
arm64        randconfig-2006-20261223    gcc-13.5.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64       randconfig-r2100-20261223    clang-17   cocci
arm64       randconfig-r2104-20261223    clang-17   cocci
arm64       randconfig-r2108-20261223    gcc-15.3.0 cocci
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2002-20261223    gcc-13.5.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
csky        randconfig-r2101-20261223    clang-24   cocci
csky        randconfig-r2300-20261223    gcc-16.2.0 sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon     randconfig-r2304-20261223    gcc-16.2.0 sparse
hexagon     randconfig-r2307-20261223    clang-24   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-1000-20261223    gcc-14
i386         randconfig-1001-20261223    gcc-14
i386         randconfig-1002-20261223    gcc-14
i386         randconfig-1003-20261223    gcc-14
i386         randconfig-2000-20261223    gcc-14
i386         randconfig-2001-20261223    gcc-14
i386         randconfig-2002-20261223    gcc-14
i386         randconfig-2003-20261223    gcc-14
i386         randconfig-2004-20261223    gcc-14
i386         randconfig-2005-20261223    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2007-20261223    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2011-20261223    clang-23
i386         randconfig-2012-20261223    clang-23
i386         randconfig-2100-20261223    clang-23   cocci
i386         randconfig-2101-20261223    clang-23   cocci
i386         randconfig-2102-20261223    clang-23   cocci
i386         randconfig-2103-20261223    clang-23   cocci
i386         randconfig-2104-20261223    clang-23   cocci
i386         randconfig-2105-20261223    clang-23   cocci
i386         randconfig-2200-20261223    gcc-14     smatch
i386         randconfig-2300-20261223    gcc-14     sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386        randconfig-r2105-20261223    clang-24   cocci
i386        randconfig-r2301-20261223    gcc-16.2.0 sparse
loongarch                alldefconfig    gcc-16.2.0
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch   randconfig-r2109-20261223    gcc-15.3.0 cocci
loongarch   randconfig-r2307-20261223    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k        randconfig-r2110-20261223    gcc-16.2.0 cocci
m68k        randconfig-r2309-20261223    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze  randconfig-r2107-20261223    gcc-16.2.0 cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips              bmips_stb_defconfig    gcc-16.2.0
mips             cu1000-neo_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips              malta_kvm_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-15.3.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-15.3.0
mips         randconfig-2200-20261223    clang-24   smatch
mips        randconfig-r2104-20261223    clang-24   cocci
mips                  rb532_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2302-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2303-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2305-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261223    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261223    gcc-15.3.0 cocci
openrisc    randconfig-r2302-20261223    gcc-16.2.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261223    gcc-11.5.0
parisc       randconfig-2001-20261223    gcc-11.5.0
parisc       randconfig-2002-20261223    clang-17
parisc       randconfig-2003-20261223    clang-17
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc                icon_defconfig    gcc-16.2.0
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc          mpc866_ads_defconfig    gcc-16.2.0
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261223    clang-24   cocci
powerpc     randconfig-r2101-20261223    clang-17   cocci
powerpc     randconfig-r2300-20261223    gcc-8.5.0  sparse
powerpc     randconfig-r2311-20261223    clang-24   sparse
powerpc     randconfig-r2311-20261223    gcc-8.5.0  sparse
powerpc             skiroot_defconfig    gcc-16.2.0
powerpc            socrates_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2004-20261223    clang-17
riscv                    allmodconfig    clang-24
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-8.5.0
riscv        randconfig-2002-20261223    gcc-8.5.0
riscv        randconfig-2003-20261223    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2006-20261223    gcc-13.5.0
riscv        randconfig-2007-20261223    gcc-13.5.0
riscv        randconfig-2200-20261223    clang-24   smatch
riscv       randconfig-r2310-20261223    gcc-8.5.0  sparse
s390                     allmodconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261223    clang-24
s390         randconfig-2001-20261223    clang-24
s390         randconfig-2002-20261223    clang-24
s390         randconfig-2003-20261223    clang-24
s390         randconfig-2004-20261223    clang-24
s390         randconfig-2005-20261223    clang-24
s390         randconfig-2006-20261223    gcc-13.5.0
s390         randconfig-2007-20261223    gcc-13.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390        randconfig-r2105-20261223    clang-17   cocci
s390        randconfig-r2109-20261223    gcc-16.2.0 cocci
s390        randconfig-r2111-20261223    gcc-15.3.0 cocci
s390        randconfig-r2309-20261223    gcc-8.5.0  sparse
sh                       allmodconfig    gcc-14
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                       j2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2104-20261223    clang-24   cocci
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7724_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc       randconfig-r2102-20261223    clang-24   cocci
sparc       randconfig-r2105-20261223    clang-24   cocci
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64     randconfig-r2100-20261223    clang-24   cocci
sparc64     randconfig-r2304-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2306-20261223    gcc-8.5.0  sparse
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2001-20261223    clang-17
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2200-20261223    clang-24   smatch
um          randconfig-r2103-20261223    clang-24   cocci
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261223    gcc-14
x86_64       randconfig-1001-20261223    gcc-14
x86_64       randconfig-1002-20261223    gcc-14
x86_64       randconfig-1003-20261223    gcc-14
x86_64       randconfig-2000-20261223    clang-23
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2002-20261223    clang-23
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2004-20261223    clang-23
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2008-20261223    gcc-14
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2100-20261223    gcc-14     cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    gcc-14     cocci
x86_64       randconfig-2103-20261223    gcc-14     cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2300-20261223    gcc-14     sparse
x86_64       randconfig-2301-20261223    gcc-14     sparse
x86_64       randconfig-2302-20261223    gcc-14     sparse
x86_64      randconfig-r2102-20261223    clang-17   cocci
x86_64      randconfig-r2102-20261223    clang-24   cocci
x86_64      randconfig-r2306-20261223    clang-24   sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa      randconfig-r2106-20261223    gcc-16.2.0 cocci
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
