Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987478;
	b=hPMUaxA8WaNlRuofJWKM8GNp0UXlejb+gDzBLJSJ0JqqYpscILOH4Ch08NsPVDKWha7l
	 iDXnKi6Z9SeFlBd/isDp6/Mri7AraP8UPGfQz34/Ey+GXFG+oMi1rX6fHQkFTVDghHuOJ
	 sKXbjEnMKWr82lEJSPSICQcLAuz37I11G6mXO9ikPC47PXRXCYQez7zEqPZ5wMVFan8S4
	 7NjM9juxp4FV97RIUZGnWlqFoIIANJ7Ogk7srfvTgRj2ezaf59Ldk7VlUXBopnPu5SBXI
	 Tkobx8/bl/52b9AV+rObM9fdiRH2/xxq9EGwh54uP2+DQtMk6lfjnXzkYaNDOZOjOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z4CAlDHTLaR3ZfZpfjYZNuqGySqoGq+VfodwsQSX+hw=;
	b=btGAeXB0fcvtuVwEogzG8hflPbc2NNOrNarHMTfh8feyYStcmHI3QknkjAfVkpw96qpI
	 62tIgoA6pY9leTK9KcuM/K7IkwdlgqfJsvmBF2CpHGB5C2VVb2M1lq9wuZyIt6xRZYAhi
	 8gxeTg4aBJmuM0Ijpx2MvDuimzp8CSXGGOJZN3q3cB3/KwkGQXh6NVZR09zHkK8VPI6TV
	 yDfK8w8j969IMb5AW9som49vBLSYBAu4JDWnIyuJoPERKak2xp7rK/mjua63g3H45+72E
	 yaB9rGf7H3xn5BjuyEgBCmzBdYfnHVygqpYBf7OKhiqMxdK/ZHCEajXg9d9ccvxZhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mG92+BdO;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB7F606A327
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 21:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mG92+BdO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795987477; x=1827523477;
  h=date:from:to:cc:subject:message-id;
  bh=PFnX+5uhqyJ2fyrcCdZj5rH9uSuhL4ZDUdDCTz48T7Y=;
  b=mG92+BdO15YVpRqPSw9oVAVZauhpd0XxasNiAB9WR4M5mwwX10a7qVrZ
   lYWzyaEpQVxqdkrds6Xrsaat0OuKIJPcUBGErraGnKtc0+ueSJ+3Dx+3y
   YJc4eDUVSwLjmgRU7s/CMuMXv22NGlIKEZgH6NhsNnQyz9ogHpzWAfVKQ
   79LJ7Vz72IzAc5uIcjSSmlW57EonkGO5HPWTbTAEWiu6Th0tP8aYtG1qu
   hGrMnaxh2yMOs9M+wriECETXvspRjO58zvFhwaP/COVqw6NexIYdUvAIM
   riVhK6KwHqMNbXhM542Ihjkn8/xZ1VlnnJZvXGDCiB98+Nl0lK7mb8nCC
   Q==;
X-CSE-ConnectionGUID: MenMfDcdT6ScHPLoJcxZMQ==
X-CSE-MsgGUID: JiR2MbGQQb+Jf/bC845pcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4722763"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4722763"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:24:36 -0800
X-CSE-ConnectionGUID: OvgmQXCcRj2yA4eRyXIUWQ==
X-CSE-MsgGUID: cjfMAridRlGDTLHaxmYILw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12785577"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 13:24:34 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXmNr-00000001ZXz-494r;
	Sun, 29 Nov 2026 21:24:31 +0000
Date: Mon, 30 Nov 2026 05:23:50 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-next] BUILD SUCCESS
 14dbe5fa6933de380a1e75dc5ad83c22eef70a0b
Message-ID: <20261130052350.7j4myLtD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git for-next
branch HEAD: 14dbe5fa6933de380a1e75dc5ad83c22eef70a0b  Merge branch 'for-7.4-fixes' into for-next

elapsed time: 912m

configs tested: 573
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-8.5.0
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2100-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2101-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2104-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261128    gcc-10.5.0 cocci
alpha                randconfig-r2107-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2110-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2301-20261128    clang-20   sparse
alpha                randconfig-r2301-20261128    clang-22   sparse
alpha                randconfig-r2301-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261128    clang-22   sparse
alpha                randconfig-r2305-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2306-20261128    gcc-15.3.0 sparse
alpha                randconfig-r2306-20261128    gcc-16.2.0 sparse
alpha                randconfig-r2306-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261128    gcc-9.5.0  sparse
alpha                randconfig-r2308-20261128    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261128    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2000-20261128    gcc-9.5.0
arc                   randconfig-2001-20261128    gcc-11.5.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261128    gcc-13.5.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261128    gcc-11.5.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261128    gcc-13.5.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2100-20261128    gcc-13.5.0 cocci
arc                  randconfig-r2100-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2103-20261128    clang-20   cocci
arc                  randconfig-r2105-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261128    gcc-12.5.0 cocci
arc                  randconfig-r2301-20261128    clang-24   sparse
arc                  randconfig-r2307-20261128    clang-24   sparse
arc                  randconfig-r2308-20261128    gcc-9.5.0  sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2101-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2103-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261128    clang-22   cocci
arm                  randconfig-r2108-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2108-20261128    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261128    gcc-12.5.0 cocci
arm                  randconfig-r2111-20261128    gcc-8.5.0  cocci
arm                  randconfig-r2304-20261128    gcc-12.5.0 sparse
arm                  randconfig-r2306-20261128    clang-24   sparse
arm                  randconfig-r2309-20261128    clang-24   sparse
arm                  randconfig-r2310-20261128    gcc-9.5.0  sparse
arm                          socfpga_defconfig    gcc-16.2.0
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2100-20261128    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261128    gcc-15.3.0 cocci
arm64                randconfig-r2106-20261128    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261128    gcc-12.5.0 cocci
arm64                randconfig-r2111-20261128    gcc-15.3.0 cocci
arm64                randconfig-r2300-20261128    clang-22   sparse
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-8.5.0  sparse
arm64                randconfig-r2309-20261128    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2101-20261128    gcc-13.5.0 cocci
csky                 randconfig-r2101-20261128    gcc-16.2.0 cocci
csky                 randconfig-r2104-20261128    clang-22   cocci
csky                 randconfig-r2109-20261128    gcc-8.5.0  cocci
csky                 randconfig-r2110-20261128    gcc-13.5.0 cocci
csky                 randconfig-r2300-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2301-20261128    gcc-10.5.0 sparse
csky                 randconfig-r2302-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261128    gcc-14     sparse
csky                 randconfig-r2311-20261128    clang-24   sparse
csky                 randconfig-r2311-20261128    gcc-14     sparse
csky                 randconfig-r2311-20261128    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2100-20261128    gcc-15.3.0 cocci
hexagon              randconfig-r2102-20261128    clang-20   cocci
hexagon              randconfig-r2102-20261128    gcc-16.2.0 cocci
hexagon              randconfig-r2102-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261128    clang-20   cocci
hexagon              randconfig-r2304-20261128    clang-24   sparse
hexagon              randconfig-r2306-20261128    gcc-14     sparse
hexagon              randconfig-r2311-20261128    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1005-20261129    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2104-20261128    gcc-8.5.0  cocci
i386                 randconfig-r2300-20261128    gcc-8.5.0  sparse
i386                 randconfig-r2303-20261128    clang-22   sparse
i386                 randconfig-r2305-20261128    clang-22   sparse
i386                 randconfig-r2308-20261128    gcc-14     sparse
i386                 randconfig-r2310-20261128    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-19
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2103-20261128    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261128    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261128    gcc-12.5.0 cocci
loongarch            randconfig-r2109-20261128    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261128    gcc-12.5.0 cocci
loongarch            randconfig-r2300-20261128    gcc-10.5.0 sparse
loongarch            randconfig-r2303-20261128    clang-24   sparse
loongarch            randconfig-r2305-20261128    gcc-12.5.0 sparse
loongarch            randconfig-r2309-20261128    clang-24   sparse
loongarch            randconfig-r2309-20261128    gcc-16.2.0 sparse
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5407c3_defconfig    clang-17
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2000-20261128    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261128    gcc-8.5.0
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2107-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2110-20261128    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261128    gcc-8.5.0  sparse
m68k                 randconfig-r2305-20261128    gcc-10.5.0 sparse
m68k                 randconfig-r2306-20261128    clang-24   sparse
m68k                 randconfig-r2307-20261128    gcc-15.3.0 sparse
m68k                 randconfig-r2307-20261128    gcc-8.5.0  sparse
m68k                 randconfig-r2310-20261128    clang-24   sparse
m68k                 randconfig-r2310-20261128    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2000-20261128    gcc-8.5.0
microblaze            randconfig-2001-20261128    gcc-11.5.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261128    clang-22   cocci
microblaze           randconfig-r2102-20261128    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2104-20261128    gcc-16.2.0 cocci
microblaze           randconfig-r2105-20261128    gcc-13.5.0 cocci
microblaze           randconfig-r2106-20261128    gcc-13.5.0 cocci
microblaze           randconfig-r2301-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2304-20261128    gcc-8.5.0  sparse
microblaze           randconfig-r2305-20261128    clang-20   sparse
microblaze           randconfig-r2306-20261128    gcc-15.3.0 sparse
microblaze           randconfig-r2309-20261128    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                           eyeq5_defconfig    clang-17
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2101-20261128    clang-22   cocci
mips                 randconfig-r2102-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2107-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2109-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2301-20261128    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261128    clang-24   sparse
mips                 randconfig-r2309-20261128    gcc-14     sparse
mips                 randconfig-r2310-20261128    clang-17   sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2000-20261128    gcc-11.5.0
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2001-20261128    gcc-11.5.0
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2101-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2104-20261128    clang-20   cocci
nios2                randconfig-r2106-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2301-20261128    gcc-8.5.0  sparse
nios2                randconfig-r2302-20261128    gcc-10.5.0 sparse
nios2                randconfig-r2306-20261128    gcc-14     sparse
nios2                randconfig-r2306-20261128    gcc-9.5.0  sparse
nios2                randconfig-r2308-20261128    clang-24   sparse
nios2                randconfig-r2310-20261128    gcc-14     sparse
nios2                randconfig-r2310-20261128    gcc-15.3.0 sparse
nios2                randconfig-r2311-20261128    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2100-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261128    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2106-20261128    gcc-15.3.0 cocci
openrisc             randconfig-r2107-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261128    gcc-10.5.0 cocci
openrisc             randconfig-r2300-20261128    clang-20   sparse
openrisc             randconfig-r2304-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2305-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2307-20261128    clang-24   sparse
openrisc             randconfig-r2307-20261128    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261128    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261128    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2000-20261128    gcc-8.5.0
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2001-20261128    gcc-9.5.0
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2102-20261128    gcc-13.5.0 cocci
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2106-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261128    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2300-20261128    gcc-12.5.0 sparse
parisc               randconfig-r2302-20261128    gcc-8.5.0  sparse
parisc               randconfig-r2303-20261128    gcc-12.5.0 sparse
parisc               randconfig-r2303-20261128    gcc-8.5.0  sparse
parisc               randconfig-r2304-20261128    clang-20   sparse
parisc               randconfig-r2308-20261128    gcc-14.4.0 sparse
parisc               randconfig-r2310-20261128    gcc-16.2.0 sparse
parisc               randconfig-r2311-20261128    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261128    gcc-8.5.0  cocci
powerpc              randconfig-r2307-20261128    gcc-14     sparse
powerpc              randconfig-r2310-20261128    clang-24   sparse
powerpc                     sam440ep_defconfig    clang-17
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2101-20261128    clang-20   cocci
powerpc64            randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc64            randconfig-r2107-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2108-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2303-20261128    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261128    gcc-8.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2105-20261128    gcc-15.3.0 cocci
riscv                randconfig-r2108-20261128    gcc-8.5.0  cocci
riscv                randconfig-r2109-20261128    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261128    gcc-8.5.0  sparse
riscv                randconfig-r2303-20261128    clang-20   sparse
riscv                randconfig-r2309-20261128    gcc-8.5.0  sparse
riscv                randconfig-r2311-20261128    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2100-20261128    gcc-8.5.0  cocci
s390                 randconfig-r2104-20261128    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261128    gcc-12.5.0 cocci
s390                 randconfig-r2109-20261128    gcc-10.5.0 cocci
s390                 randconfig-r2302-20261128    gcc-12.5.0 sparse
s390                 randconfig-r2305-20261128    gcc-10.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2101-20261128    gcc-15.3.0 cocci
sh                   randconfig-r2102-20261128    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261128    gcc-13.5.0 cocci
sh                   randconfig-r2302-20261128    clang-24   sparse
sh                   randconfig-r2304-20261128    gcc-10.5.0 sparse
sh                   randconfig-r2305-20261128    clang-24   sparse
sh                   randconfig-r2306-20261128    gcc-14     sparse
sh                   randconfig-r2307-20261128    gcc-14     sparse
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                             titan_defconfig    clang-17
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2104-20261128    gcc-13.5.0 cocci
sparc                randconfig-r2106-20261128    gcc-10.5.0 cocci
sparc                randconfig-r2302-20261128    gcc-8.5.0  sparse
sparc                randconfig-r2304-20261128    gcc-10.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2103-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2104-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261128    gcc-10.5.0 cocci
sparc64              randconfig-r2108-20261128    gcc-12.5.0 cocci
sparc64              randconfig-r2110-20261128    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261128    gcc-13.5.0 cocci
sparc64              randconfig-r2303-20261128    gcc-8.5.0  sparse
sparc64              randconfig-r2307-20261128    gcc-14     sparse
sparc64              randconfig-r2308-20261128    gcc-14     sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2107-20261128    gcc-13.5.0 cocci
um                   randconfig-r2110-20261128    gcc-10.5.0 cocci
um                   randconfig-r2110-20261128    gcc-12.5.0 cocci
um                   randconfig-r2111-20261128    gcc-12.5.0 cocci
um                   randconfig-r2301-20261128    gcc-12.5.0 sparse
um                   randconfig-r2302-20261128    clang-20   sparse
um                   randconfig-r2302-20261128    clang-22   sparse
um                   randconfig-r2303-20261128    gcc-10.5.0 sparse
um                   randconfig-r2307-20261128    gcc-14     sparse
um                   randconfig-r2309-20261128    gcc-15.3.0 sparse
um                   randconfig-r2311-20261128    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261128    clang-22
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261128    clang-22
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261128    clang-22
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261128    clang-22
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2100-20261128    gcc-12     cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    gcc-14     cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2100-20261128    clang-22   cocci
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2108-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2108-20261128    gcc-15.3.0 cocci
x86_64               randconfig-r2109-20261128    gcc-10.5.0 cocci
x86_64               randconfig-r2309-20261128    gcc-14     sparse
x86_64               randconfig-r2310-20261128    gcc-14     sparse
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261128    clang-20   cocci
xtensa               randconfig-r2103-20261128    clang-22   cocci
xtensa               randconfig-r2105-20261128    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261128    gcc-13.5.0 cocci
xtensa               randconfig-r2300-20261128    clang-24   sparse
xtensa               randconfig-r2305-20261128    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
