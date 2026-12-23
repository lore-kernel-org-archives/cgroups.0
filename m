Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054517;
	b=z8xx1UN7/wc3rlsnhl07isM++u5IhsfQLzEzamwZCbgAyxi7x1WYkMIXQI46kI35UVJy
	 pnA15/62y1c2HhqsKNEqbonwKQPQbBA+Ea3hga26OapvbgfGPPmWo3NvaGmQl1h7fqy2A
	 Xu5kORaFK5nnSAkTS5Gy1jnwv0rtIRwLPKOk4KGtCcAO4FbIBdnDPIU24dOOLYvGycTNr
	 eNglFoGdDO8cphg7aYli9OT7NJL7rxPtyxexFqU6EgxhY8ZWMNvxLJUlWVdR2BB+7/cfe
	 UY990SxYr3y4cPP19hTAzieGGQOPWRL4d9aAJTHgdMb2EAfpsRN8Nh7AeyIE2YAczHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RNzfl1glxIcrfv81SbepKK6jkHouTpyTijwJBIlchGI=;
	b=esv3MKdd5mSsZMUfWqD00TX9aeJrPX34jACBzijNBgzuL9CAANzUEUF7NNbu1MIIACTi
	 syjIn/PSarbVipK2H+CayBz82Z4uMUlhBvSpJgEldALFDb5s/xFBTApTQUsS1O+uaJABQ
	 hButsL93Dn9NWPt6LHJritmtNwt/gr3qxkq4f0ZFZwAo6iYFSTrEOnRhJy3V1e0OoJPI4
	 zw+hxZ+JzFq+fcT050qLZp/mYgWrlJ/WIr2OeY3mU7Od/p5hjudbc4lhnHYg7xYMDUXnI
	 O9bnTtUeGgdvQVxx6p4f8gzhExDGtbXbW1MVNUg5+FrUSmWqYaYHw/Pq1KsqJNlDa1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Na8DqqN/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4E7606A31A
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 19:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Na8DqqN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798054517; x=1829590517;
  h=date:from:to:cc:subject:message-id;
  bh=RNzfl1glxIcrfv81SbepKK6jkHouTpyTijwJBIlchGI=;
  b=Na8DqqN/O54o38+ma/cIwiGyp1xAQRcNNmnqIyA/uvKMB5GwyuFKUVqO
   8jOj6qhnwL3M250oyii2GxLlmsnXIIxaa9auclq3swTLTfUWoS66IfDyP
   0Yp+F9X/QgXdJMn1Xd5sF8qsx0CW7RxnI/b3LwaklyB9Croz5FrHjiMpQ
   2QQhWIiHzZGIDtf64C2YiOb0zfMVUmYTKybUru9g/MQVgRoHTbGZLTtzT
   NbEGam+bePwa27jsL4zcAShj0C6bmaPaKo0cldkV59zlhRSV3Lq563+6u
   74tNAoQJWKUEuAWri+o3Pksi8pw9fP+LTKJRpf03hfxu382T7hP+7/gbH
   w==;
X-CSE-ConnectionGUID: hQ1c+9DbSFuTFVTJ8kI6Qw==
X-CSE-MsgGUID: O3MzBujSS9y2pxMZCHPpmg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7113269"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7113269"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:35:17 -0800
X-CSE-ConnectionGUID: N4oXfOBhQPiwwPU72LyXVA==
X-CSE-MsgGUID: 4Flq0t2vSiKfJywx9MaEbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19275443"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 23 Dec 2026 11:35:14 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgS7E-000000006vZ-2lgG;
	Wed, 23 Dec 2026 19:35:12 +0000
Date: Thu, 24 Dec 2026 03:35:11 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-7.5-fixes] BUILD SUCCESS
 ee694dcbb5e887fa3048a193b90ffaa9f1f8a938
Message-ID: <20261224033511.CvxyVqAb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git for-7.5-fixes
branch HEAD: ee694dcbb5e887fa3048a193b90ffaa9f1f8a938  cgroup/freezer: don't update the frozen state of removed cgroups

elapsed time: 1493m

configs tested: 344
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
arc         randconfig-r2301-20261223    clang-24   sparse
arc         randconfig-r2301-20261223    gcc-8.5.0  sparse
arc         randconfig-r2304-20261223    clang-24   sparse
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
arm64       randconfig-r2305-20261223    clang-24   sparse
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
csky        randconfig-r2302-20261223    clang-24   sparse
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
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2104-20261223    clang-24   cocci
mips                  rb532_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2101-20261223    gcc-12.5.0 cocci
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
powerpc64   randconfig-r2100-20261223    gcc-12.5.0 cocci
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
sh          randconfig-r2300-20261223    clang-24   sparse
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
sparc64     randconfig-r2105-20261223    gcc-12.5.0 cocci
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
um          randconfig-r2303-20261223    clang-24   sparse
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
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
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
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci
xtensa      randconfig-r2106-20261223    gcc-16.2.0 cocci
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
