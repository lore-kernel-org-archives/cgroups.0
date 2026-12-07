Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606193;
	b=DGkemJaw7SQds8JzSO31QC9D75DMO2vyR0QyoBSa3B2R2qw1rOfqD+Zfu3N17dP3RqQT
	 uHhzmPR9kFGBxB6JDv1ZfHmruQwpkzD+ZDQeoq3askHnimzb9ToElYQAXaF1el6eJmkWe
	 IuFcaki5q1nolDhylZ8v08ppbipwR4Tpd729+mKgtUGopgZsPADvZxpGmDBe/BFq8vHGd
	 XPhKCGwAvXMWKLFEgXJAgUD8ZkXEmJEYQcXcO2PGN1UOjb/2rgvTHMZfDtKkTG1taUllK
	 m5kWm/Dt6Z/4lK9prd//3jrCkO89dsxYydCMYTcJLf6RdEr4pTlHF6Wz2zG87J+/z3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AWDwpFBTCb2DZ3qhZL84RicplSkfxeQcWZN7k65ln5Y=;
	b=jzltXIH8y+dHEZ5+PMG41ZufkfOgS+gUtuVEF1GMwW/95NFPdHrYAjUwaOmyey98bzBz
	 LXA98kVzkuU/aa1Yx+f2VcPpZXXBLreVcNM0jp7zB1y26Rn5fsahRJR0gwtzitUsZR9jF
	 /XRebYD9/ardhIBcyZabQkjU3JJMosK8UYQYn4Rc2sP4VnA3f8hXaOl4qXC4qjc/vDfeh
	 DIDZo4Ut7c1XFQp0RFwos4x1fRAUtVlCS83eMB/PGOOboB0ZWv9FD2P6QlABGV9sLRdyX
	 3DKJF6voHqCZ+6x9dB5dxSxu3oAZHl8pgkRW0Rqc3dWl+fU+1AK1hxMX2K15gGna1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMis1TUH;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0272606A332
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 01:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0272606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMis1TUH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796606193; x=1828142193;
  h=date:from:to:cc:subject:message-id;
  bh=0UwNMc6FHt79gmGwcZRwuk0rRqPE1TFyEfa/JCApENU=;
  b=dMis1TUHkuw1mMpdQ54gaMCb/ngQuUUqNK7JnGTsNcnxxfG4LBJGq9Hf
   IQ3RpvkET0Zr55qqRxkhlpcqBhS0do15li9x5XXH49QdhjyjnmBIF9YfZ
   USmIwiiXb1Jz9vYEz4DFRqI470HgnZ+gudCN7cxyaJRkdbjbtE6kpYn0h
   BhjRNnPOYthIglNc/VzR9CWraAJhSaSr2rDZRDaaArZ+KdnLZpC30z/bm
   TzCc+zncuag5sfQp0tj+NcW2+/j64f7h583TDtp8G4SwG0NdnLibyuzfG
   hJvY3kaHvBKSBu5UOsDWD631MElAnmT1urbV2rg/GCgtqLWre/POSMRoJ
   g==;
X-CSE-ConnectionGUID: IQrvLvvBRCi8wWrF7iYR/A==
X-CSE-MsgGUID: PlpRpyC0TOKjhEOE1/DCSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="257828"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="257828"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:16:31 -0800
X-CSE-ConnectionGUID: QUQHriIITte5nnbcNE28zw==
X-CSE-MsgGUID: jb+aUuOhQ425Z8NCp3dJnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="15078427"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 17:16:30 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNL9-00000001oex-29nX;
	Mon, 07 Dec 2026 01:16:27 +0000
Date: Mon, 07 Dec 2026 09:16:15 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-7.4-fixes] BUILD SUCCESS
 32c7f8ae3bba90b86d2b93bc8bbcf97879be5bfb
Message-ID: <20261207091615.jpNRn9RB-lkp@intel.com>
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
branch HEAD: 32c7f8ae3bba90b86d2b93bc8bbcf97879be5bfb  cgroup: don't lose a task in css_task_iter when a migration fails

elapsed time: 763m

configs tested: 516
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2106-20261205    gcc-10.5.0 cocci
alpha                randconfig-r2306-20261205    gcc-9.5.0  sparse
alpha                randconfig-r2307-20261205    clang-17   sparse
alpha                randconfig-r2307-20261205    clang-22   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                  randconfig-r2100-20261205    clang-19   cocci
arc                  randconfig-r2101-20261205    clang-19   cocci
arc                  randconfig-r2102-20261205    clang-20   cocci
arc                  randconfig-r2102-20261205    gcc-13.5.0 cocci
arc                  randconfig-r2105-20261205    clang-22   cocci
arc                  randconfig-r2106-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2107-20261205    gcc-10.5.0 cocci
arc                  randconfig-r2107-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261205    gcc-10.5.0 cocci
arc                  randconfig-r2109-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2302-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261205    gcc-12.5.0 sparse
arc                  randconfig-r2309-20261205    gcc-10.5.0 sparse
arc                  randconfig-r2310-20261205    gcc-11.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1000-20261207    gcc-8.5.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1001-20261207    gcc-8.5.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1002-20261207    gcc-8.5.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-1003-20261207    gcc-8.5.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261205    clang-22   cocci
arm                  randconfig-r2107-20261205    gcc-10.5.0 cocci
arm                  randconfig-r2111-20261205    gcc-16.2.0 cocci
arm                  randconfig-r2300-20261205    gcc-11.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261206    gcc-11.5.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261206    gcc-11.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261206    gcc-11.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261206    gcc-11.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2103-20261205    clang-20   cocci
arm64                randconfig-r2103-20261205    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2300-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2302-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2302-20261205    gcc-11.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261205    gcc-9.5.0  sparse
arm64                randconfig-r2311-20261205    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2104-20261205    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261205    gcc-16.2.0 cocci
csky                 randconfig-r2108-20261205    gcc-8.5.0  cocci
csky                 randconfig-r2110-20261205    gcc-10.5.0 cocci
csky                 randconfig-r2311-20261205    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2101-20261205    clang-20   cocci
hexagon              randconfig-r2102-20261205    clang-22   cocci
hexagon              randconfig-r2102-20261205    gcc-9.5.0  cocci
hexagon              randconfig-r2108-20261205    gcc-16.2.0 cocci
hexagon              randconfig-r2304-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2305-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2305-20261205    gcc-12.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1000-20261207    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1001-20261207    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1002-20261207    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1003-20261207    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1004-20261207    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386        buildonly-randconfig-1005-20261207    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2100-20261205    clang-20   cocci
i386                 randconfig-r2101-20261205    clang-22   cocci
i386                 randconfig-r2104-20261205    gcc-9.5.0  cocci
i386                 randconfig-r2105-20261205    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261205    gcc-10.5.0 cocci
i386                 randconfig-r2110-20261205    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261205    gcc-14     sparse
i386                 randconfig-r2303-20261205    gcc-14     sparse
i386                 randconfig-r2306-20261205    clang-17   sparse
i386                 randconfig-r2306-20261205    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2101-20261205    gcc-8.5.0  cocci
loongarch            randconfig-r2101-20261205    gcc-9.5.0  cocci
loongarch            randconfig-r2103-20261205    gcc-13.5.0 cocci
loongarch            randconfig-r2110-20261205    gcc-10.5.0 cocci
loongarch            randconfig-r2301-20261205    gcc-14     sparse
loongarch            randconfig-r2307-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2308-20261205    gcc-9.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2100-20261205    gcc-9.5.0  cocci
m68k                 randconfig-r2106-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2110-20261205    gcc-16.2.0 cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261205    gcc-10.5.0 sparse
m68k                 randconfig-r2305-20261205    gcc-11.5.0 sparse
m68k                 randconfig-r2305-20261205    gcc-14     sparse
m68k                 randconfig-r2306-20261205    gcc-10.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze           randconfig-r2101-20261205    gcc-13.5.0 cocci
microblaze           randconfig-r2102-20261205    gcc-9.5.0  cocci
microblaze           randconfig-r2104-20261205    gcc-13.5.0 cocci
microblaze           randconfig-r2105-20261205    gcc-9.5.0  cocci
microblaze           randconfig-r2106-20261205    gcc-16.2.0 cocci
microblaze           randconfig-r2300-20261205    gcc-12.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2103-20261205    gcc-13.5.0 cocci
mips                 randconfig-r2103-20261205    gcc-9.5.0  cocci
mips                 randconfig-r2104-20261205    clang-19   cocci
mips                 randconfig-r2107-20261205    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261205    gcc-11.5.0 sparse
mips                 randconfig-r2303-20261205    gcc-12.5.0 sparse
mips                 randconfig-r2303-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261205    gcc-10.5.0 sparse
mips                 randconfig-r2310-20261205    gcc-11.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261205    gcc-9.5.0  cocci
nios2                randconfig-r2105-20261205    clang-20   cocci
nios2                randconfig-r2105-20261205    gcc-9.5.0  cocci
nios2                randconfig-r2106-20261205    gcc-16.2.0 cocci
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261205    gcc-10.5.0 cocci
nios2                randconfig-r2111-20261205    gcc-10.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2102-20261205    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261205    clang-19   cocci
openrisc             randconfig-r2104-20261205    gcc-9.5.0  cocci
openrisc             randconfig-r2105-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2301-20261205    gcc-10.5.0 sparse
openrisc             randconfig-r2301-20261205    gcc-8.5.0  sparse
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
openrisc             randconfig-r2310-20261205    gcc-10.5.0 sparse
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc                randconfig-1000-20261206    gcc-8.5.0
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261206    gcc-8.5.0
parisc                randconfig-1001-20261207    clang-24
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2103-20261205    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-8.5.0  cocci
parisc               randconfig-r2304-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2309-20261205    clang-17   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261207    clang-24
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2101-20261205    gcc-13.5.0 cocci
powerpc              randconfig-r2102-20261205    gcc-13.5.0 cocci
powerpc              randconfig-r2105-20261205    clang-19   cocci
powerpc              randconfig-r2110-20261205    gcc-16.2.0 cocci
powerpc              randconfig-r2301-20261205    gcc-11.5.0 sparse
powerpc              randconfig-r2309-20261205    clang-22   sparse
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2103-20261205    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261205    gcc-13.5.0 cocci
powerpc64            randconfig-r2107-20261205    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2310-20261205    clang-22   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2108-20261205    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261205    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261205    gcc-10.5.0 cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2306-20261205    gcc-11.5.0 sparse
riscv                randconfig-r2307-20261205    gcc-11.5.0 sparse
riscv                randconfig-r2310-20261205    clang-17   sparse
riscv                randconfig-r2311-20261205    gcc-11.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                  randconfig-2200-20261206    gcc-14.4.0 smatch
s390                 randconfig-r2103-20261205    clang-22   cocci
s390                 randconfig-r2111-20261205    gcc-10.5.0 cocci
s390                 randconfig-r2304-20261205    gcc-14     sparse
s390                 randconfig-r2309-20261205    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2102-20261205    gcc-13.5.0 cocci
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                   randconfig-r2109-20261205    gcc-16.2.0 cocci
sh                   randconfig-r2303-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2304-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2307-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2308-20261205    gcc-11.5.0 sparse
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261205    gcc-13.5.0 cocci
sparc                randconfig-r2105-20261205    gcc-13.5.0 cocci
sparc                randconfig-r2107-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261205    gcc-12.5.0 sparse
sparc                randconfig-r2303-20261205    gcc-11.5.0 sparse
sparc                randconfig-r2308-20261205    clang-22   sparse
sparc                randconfig-r2309-20261205    gcc-9.5.0  sparse
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2104-20261205    clang-20   cocci
sparc64              randconfig-r2107-20261205    gcc-16.2.0 cocci
sparc64              randconfig-r2309-20261205    gcc-11.5.0 sparse
sparc64              randconfig-r2311-20261205    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2100-20261205    gcc-13.5.0 cocci
um                   randconfig-r2100-20261205    gcc-8.5.0  cocci
um                   randconfig-r2104-20261205    clang-22   cocci
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
um                   randconfig-r2109-20261205    gcc-16.2.0 cocci
um                   randconfig-r2109-20261205    gcc-8.5.0  cocci
um                   randconfig-r2308-20261205    gcc-11.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261207    clang-22
x86_64                randconfig-1001-20261207    clang-22
x86_64                randconfig-1002-20261207    clang-22
x86_64                randconfig-1003-20261207    clang-22
x86_64                randconfig-1004-20261207    clang-22
x86_64                randconfig-1005-20261207    clang-22
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2101-20261205    gcc-13.5.0 cocci
x86_64               randconfig-r2111-20261205    gcc-16.2.0 cocci
x86_64               randconfig-r2301-20261205    gcc-11.5.0 sparse
x86_64               randconfig-r2306-20261205    clang-22   sparse
x86_64               randconfig-r2308-20261205    clang-17   sparse
x86_64               randconfig-r2311-20261205    gcc-11.5.0 sparse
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
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2102-20261205    clang-19   cocci
xtensa               randconfig-r2111-20261205    gcc-8.5.0  cocci
xtensa               randconfig-r2301-20261205    gcc-12.5.0 sparse
xtensa               randconfig-r2302-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
