Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292811;
	b=vZ5MpwPiCfu0MpwWV+iHWIVEDYDDrQYBGHrd4dg3hl/NoGtJU9hbroYjdePpVg/q4Lq/
	 JqdQ/BpGcqr1RdckiYoT7JOWUHDebUvXXVOSJiSS0G4anPdr6m5DXoUkz9auKd0AdTDb5
	 xdufeAnatJQJBdj7mKCsrhVIi8e8gyjlQXbaX2jHl4YwBD2c1q3gTpS4RikmHb6xcbP7r
	 pgRBr30apn/75XnGiQ+na4b543X6kFzabDgH/75s8QwMoZRXhNi2kuysOmelZBZzbyhSB
	 MYoowR0756gs+b9HXpVhwr8epzOjhtJDtSHlKgJcGAjwAxU4waK13ZiBMPvOJQru3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292811;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Oz9HEcZ+rDR62P5ik0lT3j2pyjEaUI/Y1jR86Rd/Uqk=;
	b=A4ZlERcYze37D261sbr/66pYsW8FVz2swBOsou3j9VK/+JSS4ryDm3u+HLKllKrhqhzT
	 9fdfvfUa+rE5JmCREBvzh0z6tCg4t3Q9UEDhrMS/YVz9VKAZiJCgqmdsZZhrJUPSZQ8b4
	 70T3pD0zZbraIHFfumFOxYwj9s/BPoVCTDLvwvlW8EYjyXUbh1saHgvMUCElkcFEUA7mG
	 I5GTlMF5Jj6ZFt+PB0fA1OjxNVboIBrOWxWR2s1rtEFV8zgoOtb5P+XgCfDi6z0kk+hZc
	 4Cjlbz2IZ9WAKsJy+5/XhyUDR+AAdiOkdhay271TdF+M4/8KjwbakYffYk6SNFB2lPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PPnqyVNG;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC616606A32D
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 00:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC616606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PPnqyVNG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797292811; x=1828828811;
  h=date:from:to:cc:subject:message-id;
  bh=Oz9HEcZ+rDR62P5ik0lT3j2pyjEaUI/Y1jR86Rd/Uqk=;
  b=PPnqyVNGxqtxndcnjKxw2KGzzpLfGjPDkar3ihx1K9R4nsLxjz38UhTq
   fKVdsjDe56jFyIHsdRD/iH0n4siL/xLjt1LKJkherSmWp9ft3mB5uY6Bp
   1Wxf3H+Tm1B+MT3D+eor0zEI4S2go1faU6WVjU8ozCjotX8CJhGcIEjNN
   /YaPUBqeMvrlQtiSrQXz/wqlrx1AXmA0t7N5QlLtpxOjx3yIADmgR7wnF
   AkIHTZQAHrbw3m9E0NU+DWVceZAxf0plVbg1zmabCf+zzIOz8Nov1ASps
   zt3o/ZA4jZIpAaLH8U/j8xEMjKvstlcXc93RbR/A0oqNghsyrXpCfF31s
   Q==;
X-CSE-ConnectionGUID: VCQmWD3fRZeIqG+Q/aWzJA==
X-CSE-MsgGUID: uOIpIiC0R1eDe9l+u7kKVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6454551"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6454551"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:00:11 -0800
X-CSE-ConnectionGUID: 7Q1lUn9HTRG46BvZfWsNNg==
X-CSE-MsgGUID: ivMXwVrYT8m9/wb6qZ2orQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16602131"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 14 Dec 2026 16:00:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdFxf-00000000Hyu-0bDI;
	Tue, 15 Dec 2026 00:00:07 +0000
Date: Tue, 15 Dec 2026 07:59:09 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:cgroup-process-membership] BUILD SUCCESS
 f7169534fa0c2dd5b1651c914aa035312460f321
Message-ID: <20261215075909.LCVioJXn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git cgroup-process-membership
branch HEAD: f7169534fa0c2dd5b1651c914aa035312460f321  cgroup: Remove CSS_TASK_ITER_PROCS and css_set->dying_tasks

elapsed time: 2951m

configs tested: 194
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-14.4.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-10.5.0
arc          randconfig-2002-20261212    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261212    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261212    gcc-16.2.0
arc          randconfig-2007-20261212    gcc-14.4.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc         randconfig-r2304-20261212    gcc-13.5.0 sparse
arm                 at91_dt_defconfig    clang-17
arm                         defconfig    clang-20
arm                   imxrt_defconfig    clang-24
arm          randconfig-2003-20261212    gcc-16.2.0
arm          randconfig-2004-20261212    gcc-10.5.0
arm          randconfig-2005-20261212    clang-23
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2100-20261212    gcc-8.5.0  cocci
arm         randconfig-r2307-20261212    gcc-15.3.0 sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2003-20261212    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-15.3.0
arm64        randconfig-2005-20261212    gcc-13.5.0
arm64        randconfig-2006-20261212    gcc-11.5.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2102-20261212    gcc-8.5.0  cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261212    gcc-10.5.0
csky         randconfig-2002-20261212    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2108-20261212    gcc-13.5.0 cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261212    clang-24
hexagon      randconfig-2001-20261212    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261212    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2301-20261212    clang-24   sparse
i386                        defconfig    clang-23
i386         randconfig-2006-20261212    gcc-14
i386         randconfig-2007-20261212    gcc-14
i386         randconfig-2008-20261212    gcc-14
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261212    gcc-14
i386         randconfig-2200-20261212    gcc-14     smatch
i386        randconfig-r2107-20261212    clang-23   cocci
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-13.5.0
loongarch    randconfig-2002-20261212    gcc-15.3.0
loongarch    randconfig-2003-20261212    clang-20
loongarch    randconfig-2200-20261212    clang-24   smatch
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-13.5.0
m68k         randconfig-2001-20261212    gcc-11.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2109-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2309-20261212    gcc-8.5.0  sparse
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261212    gcc-12.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2311-20261212    gcc-8.5.0  sparse
mips                  malta_defconfig    gcc-16.2.0
mips         randconfig-2000-20261212    clang-17
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    gcc-14.4.0
mips         randconfig-2200-20261212    clang-19   smatch
mips        randconfig-r2110-20261212    clang-23   cocci
mips        randconfig-r2303-20261212    gcc-8.5.0  sparse
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-11.5.0
nios2        randconfig-2001-20261212    gcc-11.5.0
nios2        randconfig-2002-20261212    gcc-11.5.0
nios2        randconfig-2003-20261212    gcc-10.5.0
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    gcc-16.2.0
openrisc     randconfig-2001-20261212    gcc-10.5.0
openrisc     randconfig-2002-20261212    gcc-16.2.0
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2103-20261212    gcc-9.5.0  cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-8.5.0
parisc       randconfig-2002-20261212    gcc-10.5.0
parisc       randconfig-2003-20261212    gcc-16.2.0
parisc64                    defconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    clang-24
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    clang-20
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261212    gcc-8.5.0
powerpc      randconfig-2004-20261212    gcc-8.5.0
powerpc      randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc     randconfig-r2104-20261212    clang-24   cocci
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2004-20261212    gcc-11.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261212    gcc-8.5.0
riscv        randconfig-2001-20261212    clang-18
riscv        randconfig-2002-20261212    clang-17
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261212    clang-24
riscv        randconfig-2005-20261212    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-13.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2306-20261212    gcc-9.5.0  sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261212    clang-20
s390         randconfig-2001-20261212    gcc-15.3.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2003-20261212    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2005-20261212    gcc-11.5.0
s390         randconfig-2006-20261212    gcc-9.5.0
s390         randconfig-2007-20261212    gcc-8.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390        randconfig-r2101-20261212    gcc-15.3.0 cocci
s390        randconfig-r2300-20261212    gcc-11.5.0 sparse
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-10.5.0
sh           randconfig-2002-20261212    gcc-12.5.0
sh           randconfig-2003-20261212    gcc-14.4.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-10.5.0
sh           randconfig-2006-20261212    gcc-16.2.0
sh           randconfig-2007-20261212    gcc-16.2.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2105-20261212    gcc-10.5.0 cocci
sh          randconfig-r2106-20261212    gcc-12.5.0 cocci
sh          randconfig-r2305-20261212    gcc-12.5.0 sparse
sh          randconfig-r2308-20261212    gcc-16.2.0 sparse
sh                     shx3_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-16.2.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-11.5.0
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2310-20261212    clang-24   sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    clang-24
um           randconfig-2001-20261212    clang-17
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261212    gcc-12
x86_64       randconfig-2003-20261212    gcc-14
x86_64       randconfig-2004-20261212    gcc-14
x86_64       randconfig-2005-20261212    gcc-14
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261212    gcc-14
x86_64       randconfig-2009-20261212    gcc-14
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261212    gcc-14
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64      randconfig-r2302-20261212    clang-23   sparse
xtensa       randconfig-2000-20261212    gcc-14.4.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
