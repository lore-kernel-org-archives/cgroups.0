Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908024;
	b=QN5oZLwDgQHfeaiDFNgQtRXRq9X05g/IK8bwyo8EmV6R/z9Cm70pd+xOxCuoLN4fwaVx
	 vgF/OJ71VEfg4wJ2pl2QouiKTuRcmgNvz4C0o12nGkqXZ3Rn2vjKJZyEUs8rXfEP6R8yB
	 8Btq6YStx/8w//RmS+rHzeXqGZCGJVLDUg8X4/LVkLkaGAr9CXDjZBgvW7nOv+bt6Av63
	 W6RGveKgvDrO74M8Xqp5tdn954zyFghDOfWDGD0C5S+8/kiDrVrtVdIGYC6Rj3H0R/Osi
	 KI80hTvVFnnpb1w64A4GV2jC51xymmcjYc88qZHdkT1/r4gPlRXqiAeAEMTLytrOOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908024;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EoONaTB92risIgrmrioc1C2Jh9CO88AaE8PFW2+PF7c=;
	b=RPC5Bu/8qSx1PRNjytke+Zn9oEstKYmh7qT4xdifinT8fU8a7kPBwOnndVC7UnKKJJ/X
	 Er+aVRvuwr/lWSpfqHX0RwwKVqJjqJADqNsqXXHD2FhWw/x4HI4vk5+PNfuBkqETRUgeJ
	 EL02KhZuU0uwXC14ps0xCKXHDZb12rL6cuE5HarSMIcW1YJob8YwpsdYFbGCieVt17i46
	 LsmNDt7ZQVswjlWBDiWsEXes3sitEX8PkaCGI2Ut5REafDWIxryUCEmtqZJE9YMLRwZlK
	 nn8KV2x9ZjW9W7dLVnw3nCeYqJhywx66F1+nmRGX0lWYhuxzu+mtGvkgqPO2UFkDHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkhZQ3WL;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305B3606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 13:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305B3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkhZQ3WL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796908023; x=1828444023;
  h=date:from:to:cc:subject:message-id;
  bh=EoONaTB92risIgrmrioc1C2Jh9CO88AaE8PFW2+PF7c=;
  b=lkhZQ3WLa1yrmI7BzXyZG7IxzWZRfrpZbM1D+ezBY/R80KSQiDbdkDhK
   eQBJn9WBvVGyHHnV1Ea/W7fMR27/zQBhEvb/LQvJv0HSqoTYnJ2dndP2F
   FuNkQ5tXIDhXWO2zSJAGBz8Y7t9P3b2iyfh8J/P1e524FTqyKfOOTWumP
   fa6JvUI+iaUqWwVlmn2xM2qBLHjgs1yA0GxZGl4SSZP1dYqArdAqJpqfT
   ZlA7a0jovKtmwB64Xga/bprDkxJp7Qs8P2vM1biDBsB6FLc18sKn6SAIw
   LuUWHajrL7Iwb6dZ0FH6G4C9CNjCUhFtzVsshe8uOYLNacE2Cg4KMgNVt
   g==;
X-CSE-ConnectionGUID: 9s9sks2/SS6oGe1hMhb9gQ==
X-CSE-MsgGUID: Mh9B0XyvR5mWl91Eo9CSSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5814632"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5814632"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:07:03 -0800
X-CSE-ConnectionGUID: KZyZolsiTtW3behRsrYZNQ==
X-CSE-MsgGUID: XjSE3yfPSTubUPDWEQH49g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15379360"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 05:07:00 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbdrO-0000000067Z-2JkG;
	Thu, 10 Dec 2026 13:06:58 +0000
Date: Thu, 10 Dec 2026 21:06:26 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-7.5] BUILD SUCCESS
 c7a6a40f07148f98a862808478457caa8cd9e0b6
Message-ID: <20261210210626.PRBdRAqg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tj/cgroup.git for-7.5
branch HEAD: c7a6a40f07148f98a862808478457caa8cd9e0b6  selftests/cgroup: test the frozen state of a cgroup with tasks and children

elapsed time: 1399m

configs tested: 745
configs skipped: 30

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2104-20261208    gcc-14     cocci
alpha                randconfig-r2107-20261208    clang-24   cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
alpha                randconfig-r2300-20261208    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    clang-20
arc                           axs103_defconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2109-20261208    clang-24   cocci
arc                  randconfig-r2300-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2302-20261208    gcc-16.2.0 sparse
arc                  randconfig-r2303-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261208    clang-24   sparse
arc                  randconfig-r2308-20261209    gcc-15.3.0 sparse
arc                  randconfig-r2310-20261208    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          axm55xx_defconfig    gcc-16.2.0
arm                          bcm2835_defconfig    clang-20
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                    milbeaut_m10v_defconfig    clang-24
arm                           moxart_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                  randconfig-r2304-20261209    gcc-11.5.0 sparse
arm                           sp7021_defconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2100-20261209    gcc-16.2.0 cocci
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2102-20261208    gcc-14     cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2109-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2110-20261208    clang-24   cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2111-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2300-20261209    gcc-11.5.0 sparse
arm64                randconfig-r2301-20261208    clang-24   sparse
arm64                randconfig-r2309-20261208    clang-22   sparse
arm64                randconfig-r2311-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2103-20261208    clang-24   cocci
csky                 randconfig-r2103-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2104-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2104-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2106-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2302-20261209    clang-22   sparse
csky                 randconfig-r2304-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2305-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2306-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2102-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2103-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2110-20261208    gcc-14     cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
hexagon              randconfig-r2300-20261208    clang-24   sparse
hexagon              randconfig-r2304-20261209    gcc-16.2.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261209    clang-23
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261209    clang-23
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261209    clang-23
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261209    clang-23
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261209    clang-23
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261209    clang-23
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261209    clang-23   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-23   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-23   sparse
i386                 randconfig-r2102-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2111-20261208    clang-24   cocci
i386                 randconfig-r2304-20261208    clang-24   sparse
i386                 randconfig-r2304-20261209    clang-22   sparse
i386                 randconfig-r2307-20261209    gcc-15.3.0 sparse
i386                 randconfig-r2307-20261209    gcc-8.5.0  sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2102-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2108-20261208    gcc-14     cocci
loongarch            randconfig-r2301-20261209    clang-22   sparse
loongarch            randconfig-r2301-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261208    clang-24   sparse
loongarch            randconfig-r2305-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
loongarch            randconfig-r2308-20261208    gcc-13.5.0 sparse
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2310-20261208    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    clang-20
m68k                         m5272c3_defconfig    clang-24
m68k                        m5282evb_defconfig    clang-24
m68k                        m5329evb_defconfig    gcc-16.2.0
m68k                             q40_defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2101-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2301-20261208    clang-24   sparse
m68k                 randconfig-r2301-20261209    gcc-16.2.0 sparse
m68k                 randconfig-r2305-20261209    gcc-16.2.0 sparse
m68k                 randconfig-r2309-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2103-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261209    gcc-16.2.0 sparse
microblaze           randconfig-r2311-20261209    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                         bcm63xx_defconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            ip28_defconfig    gcc-16.2.0
mips                            ip32_defconfig    clang-20
mips                            jazz_defconfig    gcc-16.2.0
mips                        lemote2f_defconfig    clang-24
mips                      loongson2k_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2104-20261208    clang-24   cocci
mips                 randconfig-r2308-20261208    clang-24   sparse
mips                 randconfig-r2309-20261208    clang-24   sparse
mips                 randconfig-r2310-20261209    gcc-8.5.0  sparse
mips                    sb1250_swarm_defconfig    clang-20
nios2                          3c120_defconfig    clang-24
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261208    clang-24   cocci
nios2                randconfig-r2101-20261209    gcc-11.5.0 cocci
nios2                randconfig-r2105-20261208    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2109-20261208    gcc-14     cocci
nios2                randconfig-r2109-20261209    clang-20   cocci
nios2                randconfig-r2309-20261209    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2306-20261208    gcc-13.5.0 sparse
openrisc             randconfig-r2307-20261208    clang-22   sparse
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-11.5.0 cocci
parisc               randconfig-r2105-20261208    clang-24   cocci
parisc               randconfig-r2302-20261209    gcc-16.2.0 sparse
parisc               randconfig-r2304-20261209    gcc-11.5.0 sparse
parisc               randconfig-r2308-20261208    clang-22   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-20
powerpc                      asp8347_defconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    clang-20
powerpc                    microwatt_defconfig    gcc-16.2.0
powerpc                      mpc512x_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2101-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261208    clang-24   cocci
powerpc              randconfig-r2107-20261209    clang-20   cocci
powerpc              randconfig-r2108-20261208    clang-24   cocci
powerpc              randconfig-r2108-20261209    clang-20   cocci
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2303-20261208    gcc-14.4.0 sparse
powerpc              randconfig-r2307-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2308-20261209    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261209    gcc-15.3.0 sparse
powerpc                      skiroot_defconfig    clang-20
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2301-20261208    gcc-14.4.0 sparse
powerpc64            randconfig-r2305-20261208    clang-24   sparse
powerpc64            randconfig-r2311-20261209    gcc-8.5.0  sparse
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2107-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2110-20261209    gcc-15.3.0 cocci
riscv                randconfig-r2111-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2304-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2103-20261208    gcc-14     cocci
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2104-20261208    gcc-13.5.0 cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2106-20261208    clang-24   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261208    gcc-10.5.0 cocci
s390                 randconfig-r2303-20261209    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                                j2_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2106-20261209    clang-20   cocci
sh                   randconfig-r2107-20261208    gcc-14     cocci
sh                   randconfig-r2108-20261209    gcc-15.3.0 cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                   randconfig-r2305-20261208    gcc-14.4.0 sparse
sh                           sdk7780_defconfig    clang-24
sh                           sdk7786_defconfig    gcc-16.2.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7721_defconfig    clang-24
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2110-20261208    gcc-10.5.0 cocci
sparc                randconfig-r2300-20261208    gcc-14.4.0 sparse
sparc                randconfig-r2301-20261209    gcc-11.5.0 sparse
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc                randconfig-r2310-20261209    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2102-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2107-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2109-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2110-20261209    clang-20   cocci
sparc64              randconfig-r2300-20261208    clang-24   sparse
sparc64              randconfig-r2305-20261208    clang-24   sparse
sparc64              randconfig-r2306-20261209    gcc-15.3.0 sparse
sparc64              randconfig-r2306-20261209    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2105-20261209    gcc-11.5.0 cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2303-20261209    clang-22   sparse
um                   randconfig-r2306-20261208    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-23   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-23   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-23   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2111-20261209    clang-20   cocci
x86_64               randconfig-r2300-20261209    clang-22   sparse
x86_64               randconfig-r2302-20261208    clang-24   sparse
x86_64               randconfig-r2306-20261208    clang-22   sparse
x86_64               randconfig-r2307-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2101-20261208    clang-24   cocci
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2104-20261209    gcc-11.5.0 cocci
xtensa               randconfig-r2105-20261209    gcc-16.2.0 cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2302-20261208    gcc-14.4.0 sparse
xtensa               randconfig-r2302-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2306-20261209    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2308-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2311-20261209    gcc-8.5.0  sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
