Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795399;
	b=OXNuShQZFf7XI+jrEoSpnTaD+Cm8ZmFAetyZQSM/qzHLmqapC/OsEsg4c3z1XfPvlwtq
	 ofBqGzIqA2pAv091oo8p/i5y3QqXRGCzU3302gM40I0EVSg0QDf9KO9poX34A0xReDpuo
	 +qPQ4dZgFfwH4AH7lxn+zrOFtnTlzNespR5oMisdUOjBF682v9LepSEWTJ/ehRY/Swsml
	 25qELwB4A9KJ0ipRu3Nm0o/pwBOzcVuh/zoBzZz75N+BqrlXNE1nNj9afNCYOqTXGZfeo
	 7ac/feYUgeVA/tUyuZAeNzTIZtG0yHM9jdMOOSw4hxuj2eBanQ1ZJ0jK/cRO+3q1A2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795399;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=p8nRQaRAMb+ouutnze9MwXVywb2l80YmFrnALjmkcRY=;
	b=YCGelg5mxQVNKPvfWdchooXlBPN50bDIflHWtRi9GsPRvUUOy/dlXEgKZ5SGCkbTMKDb
	 67ktGO5KY9qV+PN3J7j8uABKUf0MCqOeiyQ7iv2fFpfheAeC2F0K0tXsHISsUEGzqRr8p
	 D5+C5GpVSU4Tdkn8nOShfKlOtX+OsvxPPIq0rMzWFpSkdj5Fgv/dcxktCv6Ek1/nYxwiV
	 SWRF4MTswYhpVSwvRfRdgL5uR+rhAqkCQ4+DDFEe8rfea2T3D9FelI7cfeI6zWVyIHwrw
	 aBFbM1fK3N+AkbMV2Hr4nIf9R4CF7EauLcNzgX0137hnl318x4MBDkbHpEVN3vTZ1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ias9BeKl;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5678B606A696
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 05:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5678B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ias9BeKl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796795399; x=1828331399;
  h=date:from:to:cc:subject:message-id;
  bh=p8nRQaRAMb+ouutnze9MwXVywb2l80YmFrnALjmkcRY=;
  b=ias9BeKliYPGzwhg3G2PeTWCWj5dpyeE7Th2DDQHPKdK974cnTvCEMDY
   n4Lu0K+VxzFcPdpkTseTj5r/5cEhbqt7mgbK6gGr8XOnMg+dDx6McO59y
   8HhOHxC0t9B96g1gtaNE10VWtH9vB9GpbZSyY4pr3mOOVNdNkujcKOaiY
   Wy8wXyx+lC85UBZdRv2OvG4XEa7a0Gzbr+INA9L/KjcAvajd4OImnr1JE
   z/EUVT47xyWj5nAmKjosZxlUUcGuDdYehspXEnSnRrk7rDmdg7eIpcUx6
   VK/cNr9sBCkoyIeBTwTg1wkr2l2O/hKrwYm+l88ik8o/kd/KBz4p8Yltz
   g==;
X-CSE-ConnectionGUID: D+Osiw1yTiOlS6nlb0RfHA==
X-CSE-MsgGUID: 99vLlEMWScCh0xB66HaLYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5694077"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5694077"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:49:58 -0800
X-CSE-ConnectionGUID: G5Hc70B4Ru+2/Xl9/2DlGw==
X-CSE-MsgGUID: hk44PsIhRUWa2jCppiB7yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15191914"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 21:49:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAYt-0000000021Q-2Lb4;
	Wed, 09 Dec 2026 05:49:55 +0000
Date: Wed, 09 Dec 2026 13:49:37 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-7.4-fixes] BUILD SUCCESS
 4e381a1ef59ed36fbfcbb2061bad057a3b496d92
Message-ID: <20261209134937.1VtCXz02-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git for-7.4-fixes
branch HEAD: 4e381a1ef59ed36fbfcbb2061bad057a3b496d92  cgroup/freezer: check own tasks and descendants for the frozen state

elapsed time: 817m

configs tested: 268
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                         realview_defconfig    clang-17
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2107-20261208    clang-24   cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2110-20261208    clang-24   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    gcc-15.3.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-24   smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
