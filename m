Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084167;
	b=J8yYOU1pLqU0GrnU4vnnWVZgQgoYVoWmvTwFeTkvBmZTzBW4ixRGnqZf0FBZwO5zkmWz
	 rttmsh74TuFzE9g1AHLa1/emlOLpGhZv+W6nEwARD5EOtrFtHpBxtJ55COwmkyJ/OKYs2
	 /ReQvBp2zxA98dDWkJNNAK6AIwx8PhlGKw3R0JObQAztI7TMG5qwE24Nt1klC5LaZrVgJ
	 T6dT6o7ya4aA6C4jWmZdzlI8jQeX4feAVaiy73wYd078mS8+8kpnREJbbvmIe0ViyEi2A
	 8TqjW0nF4B49NddjzVkoemdVTR5lVZZUA/KKudUi+z+zSlk5mVjx8wT/CKjCYKI2omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wwQmAHTW+a2tObc92Cf9ILw5Nzlyo7PLjTU2kqNSgKs=;
	b=Ap4T8ycRBo4k2s6AucoB5Vvu78wPkJT8r5dl3S1YmWQ3exIJd+S14EOuTSORSjV6eTfv
	 XigcqRZKjE+bb5TEdR/1y/3ECUSs2RxSXBEdUmEFbAG95kYlqUNAyBcwcfv/cSuAY3Pj7
	 qReEAFNnMD+dxyHylcB1hKfUY/1ud9qQAh3nCrdgNLxym8G8TLN6lNS0aGrs9UGKG4hUK
	 8HgZCUP4Nvgd0gj55+EY13No2iNtEXE6jgvRzMpaRYs05zskyLUUIsTwAiRd5SqxyEFzJ
	 Z4CTtqc6n6+owBX6N8lR6cj07x+ALqNKXOzpl41nIT7qIb5AlLPKOeWXLMoty7u96WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hoQqL6tM;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1727606A31A
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 00:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hoQqL6tM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796084166; x=1827620166;
  h=date:from:to:cc:subject:message-id;
  bh=wwQmAHTW+a2tObc92Cf9ILw5Nzlyo7PLjTU2kqNSgKs=;
  b=hoQqL6tMNwe7kg1VMvCUpFfFpuWTHMd2/tPOxUf351y8Pc9W6yOJWb55
   Z2KZ29Kb6M3cjcAKHXSAVfk/DFJUR1VBIHBv3vwhqAKrUsLFyq/urIRT/
   adZLFnzmrEFg5MeOO8CXpFvbtHor8yIGdRtbVfXYUqtw0Tjjn+ShgeP5J
   2GyQxaSlfwC30CAq4Ow5XpAvYzN7976f9fYnjdwBpMIF6bhwsOPoVJ++B
   S0tQDJZtEv1lzzEy3IQw17zR/F8Dqs8dSLWWcXNFRBD0TQ3t3mCbCM77s
   XJXHSsU5xjMIJSuYiFVKsP2Ca+opUHlair0N4sW/8AEIVvfoOtlRUnrXE
   w==;
X-CSE-ConnectionGUID: NQrsdihNRwq5UCzZjGuYSQ==
X-CSE-MsgGUID: NBTOn3QhQpiSQkRNOA+nVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4846004"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4846004"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:16:06 -0800
X-CSE-ConnectionGUID: yQk+bV3nRamY6rpOdHhEzw==
X-CSE-MsgGUID: /lnYCBWPQTSt44U7aZ4iAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4556157"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 16:16:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBXO-00000001bp5-1GNl;
	Tue, 01 Dec 2026 00:16:02 +0000
Date: Tue, 01 Dec 2026 08:15:15 +0800
From: kernel test robot <lkp@intel.com>
To: Tejun Heo <tj@kernel.org>
Cc: cgroups@vger.kernel.org
Subject: [tj-cgroup:for-next] BUILD SUCCESS
 7da6eb0e0177edff74d288f94511fa55155d8477
Message-ID: <20261201081515.TTpWhM52-lkp@intel.com>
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
branch HEAD: 7da6eb0e0177edff74d288f94511fa55155d8477  Merge branch 'for-7.5' into for-next

elapsed time: 792m

configs tested: 779
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261129    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261129    gcc-16.2.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261129    gcc-10.5.0 smatch
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                randconfig-r2100-20261129    gcc-16.2.0 cocci
alpha                randconfig-r2101-20261129    gcc-16.2.0 cocci
alpha                randconfig-r2103-20261129    gcc-10.5.0 cocci
alpha                randconfig-r2107-20261129    gcc-12.5.0 cocci
alpha                randconfig-r2107-20261129    gcc-16.2.0 cocci
alpha                randconfig-r2107-20261129    gcc-8.5.0  cocci
alpha                randconfig-r2302-20261129    gcc-10.5.0 sparse
alpha                randconfig-r2302-20261129    gcc-15.3.0 sparse
alpha                randconfig-r2304-20261129    clang-24   sparse
alpha                randconfig-r2304-20261129    gcc-10.5.0 sparse
alpha                randconfig-r2307-20261129    clang-24   sparse
alpha                randconfig-r2308-20261129    gcc-10.5.0 sparse
alpha                randconfig-r2311-20261130    gcc-11.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    clang-17
arc                         nsimosci_defconfig    clang-24
arc                   randconfig-1000-20261130    gcc-8.5.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1001-20261130    gcc-8.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-2000-20261129    gcc-10.5.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261129    gcc-10.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261129    gcc-10.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261129    gcc-10.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261129    gcc-10.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261129    gcc-10.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261129    gcc-10.5.0 smatch
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2101-20261129    clang-24   cocci
arc                  randconfig-r2102-20261129    clang-24   cocci
arc                  randconfig-r2109-20261129    clang-17   cocci
arc                  randconfig-r2110-20261129    gcc-13.5.0 cocci
arc                  randconfig-r2111-20261130    gcc-14.4.0 cocci
arc                  randconfig-r2302-20261130    gcc-11.5.0 sparse
arc                  randconfig-r2303-20261129    gcc-14     sparse
arc                  randconfig-r2308-20261129    gcc-8.5.0  sparse
arc                  randconfig-r2310-20261129    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                   randconfig-1000-20261130    gcc-8.5.0
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1001-20261130    gcc-8.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1002-20261130    gcc-8.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1003-20261130    gcc-8.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-2000-20261129    gcc-16.2.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261129    gcc-16.2.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261129    gcc-16.2.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261129    clang-17   smatch
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2105-20261129    clang-22   cocci
arm                  randconfig-r2105-20261129    gcc-16.2.0 cocci
arm                  randconfig-r2110-20261129    gcc-11.5.0 cocci
arm                  randconfig-r2302-20261129    clang-22   sparse
arm                  randconfig-r2302-20261129    clang-24   sparse
arm                  randconfig-r2304-20261130    gcc-11.5.0 sparse
arm                  randconfig-r2305-20261129    gcc-13.5.0 sparse
arm                  randconfig-r2305-20261129    gcc-14     sparse
arm                  randconfig-r2306-20261130    gcc-11.5.0 sparse
arm                  randconfig-r2307-20261129    gcc-8.5.0  sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261130    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261130    gcc-16.2.0
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261130    gcc-16.2.0
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261130    gcc-16.2.0
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-2000-20261129    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261129    gcc-16.2.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261129    gcc-16.2.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261129    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2100-20261129    gcc-10.5.0 cocci
arm64                randconfig-r2102-20261129    gcc-11.5.0 cocci
arm64                randconfig-r2107-20261130    clang-22   cocci
arm64                randconfig-r2110-20261130    gcc-14.4.0 cocci
arm64                randconfig-r2111-20261129    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261129    gcc-14     sparse
arm64                randconfig-r2300-20261129    gcc-8.5.0  sparse
arm64                randconfig-r2301-20261129    gcc-8.5.0  sparse
arm64                randconfig-r2304-20261129    gcc-11.5.0 sparse
arm64                randconfig-r2305-20261129    gcc-11.5.0 sparse
arm64                randconfig-r2308-20261129    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-11.5.0 sparse
arm64                randconfig-r2311-20261129    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261130    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1001-20261130    gcc-16.2.0
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-2000-20261129    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261129    gcc-16.2.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261129    gcc-16.2.0 smatch
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261129    gcc-10.5.0 cocci
csky                 randconfig-r2101-20261129    gcc-11.5.0 cocci
csky                 randconfig-r2101-20261129    gcc-9.5.0  cocci
csky                 randconfig-r2102-20261129    gcc-8.5.0  cocci
csky                 randconfig-r2103-20261129    clang-22   cocci
csky                 randconfig-r2104-20261129    gcc-10.5.0 cocci
csky                 randconfig-r2104-20261129    gcc-9.5.0  cocci
csky                 randconfig-r2106-20261129    gcc-13.5.0 cocci
csky                 randconfig-r2106-20261129    gcc-8.5.0  cocci
csky                 randconfig-r2107-20261129    clang-17   cocci
csky                 randconfig-r2108-20261129    gcc-13.5.0 cocci
csky                 randconfig-r2108-20261130    gcc-14.4.0 cocci
csky                 randconfig-r2110-20261129    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261129    gcc-14     sparse
csky                 randconfig-r2302-20261129    gcc-15.3.0 sparse
csky                 randconfig-r2304-20261129    gcc-15.3.0 sparse
csky                 randconfig-r2306-20261129    clang-24   sparse
csky                 randconfig-r2309-20261129    gcc-8.5.0  sparse
csky                 randconfig-r2310-20261129    clang-24   sparse
csky                 randconfig-r2311-20261129    gcc-10.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-2000-20261129    gcc-16.2.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261129    gcc-16.2.0
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261129    clang-20   smatch
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon              randconfig-r2102-20261129    gcc-10.5.0 cocci
hexagon              randconfig-r2102-20261129    gcc-12     cocci
hexagon              randconfig-r2102-20261129    gcc-16.2.0 cocci
hexagon              randconfig-r2104-20261129    gcc-16.2.0 cocci
hexagon              randconfig-r2105-20261129    clang-24   cocci
hexagon              randconfig-r2106-20261130    clang-22   cocci
hexagon              randconfig-r2109-20261129    gcc-11.5.0 cocci
hexagon              randconfig-r2305-20261129    clang-22   sparse
hexagon              randconfig-r2306-20261129    clang-17   sparse
hexagon              randconfig-r2306-20261129    gcc-8.5.0  sparse
hexagon              randconfig-r2307-20261129    clang-20   sparse
hexagon              randconfig-r2308-20261129    gcc-11.5.0 sparse
hexagon              randconfig-r2308-20261129    gcc-14     sparse
hexagon              randconfig-r2308-20261130    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261130    gcc-13
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1001-20261130    gcc-13
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1002-20261130    gcc-13
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1003-20261130    gcc-13
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1004-20261130    gcc-13
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1005-20261130    gcc-13
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1006-20261130    gcc-13
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-2000-20261129    clang-22
i386                  randconfig-2000-20261129    gcc-14
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261129    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261129    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261129    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261129    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261129    clang-22
i386                  randconfig-2005-20261129    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261129    gcc-14     cocci
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261129    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2102-20261129    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2103-20261129    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261129    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261129    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2200-20261129    gcc-14     smatch
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261129    clang-22   sparse
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261129    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2302-20261129    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                 randconfig-r2100-20261129    gcc-11.5.0 cocci
i386                 randconfig-r2102-20261129    gcc-16.2.0 cocci
i386                 randconfig-r2103-20261129    clang-24   cocci
i386                 randconfig-r2105-20261129    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261129    gcc-13.5.0 cocci
i386                 randconfig-r2300-20261129    clang-22   sparse
i386                 randconfig-r2300-20261129    gcc-14     sparse
i386                 randconfig-r2301-20261129    clang-24   sparse
i386                 randconfig-r2301-20261129    gcc-14     sparse
i386                 randconfig-r2306-20261129    gcc-11.5.0 sparse
i386                 randconfig-r2307-20261129    clang-24   sparse
i386                 randconfig-r2307-20261129    gcc-10.5.0 sparse
i386                 randconfig-r2309-20261129    clang-20   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-2000-20261129    gcc-15.3.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261129    gcc-15.3.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2200-20261129    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2106-20261129    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-14.4.0 cocci
loongarch            randconfig-r2108-20261129    clang-17   cocci
loongarch            randconfig-r2111-20261129    gcc-13.5.0 cocci
loongarch            randconfig-r2111-20261129    gcc-16.2.0 cocci
loongarch            randconfig-r2301-20261129    clang-22   sparse
loongarch            randconfig-r2303-20261129    gcc-13.5.0 sparse
loongarch            randconfig-r2304-20261129    gcc-14     sparse
loongarch            randconfig-r2305-20261129    gcc-10.5.0 sparse
loongarch            randconfig-r2307-20261129    gcc-8.5.0  sparse
loongarch            randconfig-r2309-20261129    clang-24   sparse
loongarch            randconfig-r2311-20261129    gcc-8.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261129    gcc-16.2.0
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261129    gcc-16.2.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261129    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2101-20261129    clang-22   cocci
m68k                 randconfig-r2108-20261129    gcc-12.5.0 cocci
m68k                 randconfig-r2108-20261129    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
m68k                 randconfig-r2110-20261129    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261129    gcc-10.5.0 sparse
m68k                 randconfig-r2300-20261130    gcc-11.5.0 sparse
m68k                 randconfig-r2303-20261130    gcc-11.5.0 sparse
m68k                 randconfig-r2304-20261129    gcc-13.5.0 sparse
m68k                 randconfig-r2305-20261129    gcc-8.5.0  sparse
m68k                 randconfig-r2307-20261129    gcc-14     sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261129    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261129    gcc-16.2.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261129    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze           randconfig-r2101-20261130    gcc-9.5.0  cocci
microblaze           randconfig-r2102-20261129    gcc-9.5.0  cocci
microblaze           randconfig-r2104-20261129    gcc-16.2.0 cocci
microblaze           randconfig-r2104-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2105-20261129    gcc-10.5.0 cocci
microblaze           randconfig-r2107-20261129    clang-24   cocci
microblaze           randconfig-r2107-20261129    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261129    clang-17   cocci
microblaze           randconfig-r2111-20261129    gcc-12.5.0 cocci
microblaze           randconfig-r2305-20261129    gcc-15.3.0 sparse
microblaze           randconfig-r2308-20261129    gcc-8.5.0  sparse
microblaze           randconfig-r2311-20261129    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    clang-24
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    gcc-16.2.0
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261129    clang-24
mips                  randconfig-2000-20261129    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2001-20261129    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2002-20261129    gcc-10.5.0
mips                  randconfig-2002-20261129    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2200-20261129    gcc-12.5.0 smatch
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2102-20261129    gcc-11.5.0 cocci
mips                 randconfig-r2108-20261129    clang-24   cocci
mips                 randconfig-r2109-20261129    gcc-9.5.0  cocci
mips                 randconfig-r2109-20261130    clang-22   cocci
mips                 randconfig-r2300-20261129    gcc-13.5.0 sparse
mips                 randconfig-r2301-20261129    gcc-15.3.0 sparse
mips                 randconfig-r2302-20261129    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261129    clang-22   sparse
mips                 randconfig-r2307-20261129    clang-17   sparse
mips                 randconfig-r2308-20261130    gcc-11.5.0 sparse
mips                 randconfig-r2310-20261129    clang-20   sparse
mips                 randconfig-r2310-20261129    clang-24   sparse
mips                 randconfig-r2311-20261129    gcc-8.5.0  sparse
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-2000-20261129    gcc-15.3.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261129    gcc-15.3.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2200-20261129    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                randconfig-r2103-20261129    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261129    gcc-11.5.0 cocci
nios2                randconfig-r2107-20261129    gcc-13.5.0 cocci
nios2                randconfig-r2110-20261129    gcc-12.5.0 cocci
nios2                randconfig-r2111-20261129    gcc-9.5.0  cocci
nios2                randconfig-r2301-20261129    gcc-14     sparse
nios2                randconfig-r2306-20261129    clang-20   sparse
nios2                randconfig-r2309-20261129    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    clang-17
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261129    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261129    gcc-14.4.0
openrisc              randconfig-2001-20261129    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261129    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2200-20261129    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261129    gcc-12     cocci
openrisc             randconfig-r2101-20261129    gcc-16.2.0 cocci
openrisc             randconfig-r2103-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2104-20261129    gcc-10.5.0 cocci
openrisc             randconfig-r2105-20261129    gcc-9.5.0  cocci
openrisc             randconfig-r2108-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2109-20261129    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261129    gcc-9.5.0  cocci
openrisc             randconfig-r2111-20261129    clang-24   cocci
openrisc             randconfig-r2111-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2301-20261129    gcc-11.5.0 sparse
openrisc             randconfig-r2302-20261129    gcc-11.5.0 sparse
openrisc             randconfig-r2303-20261129    gcc-11.5.0 sparse
openrisc             randconfig-r2310-20261129    gcc-11.5.0 sparse
openrisc                        virt_defconfig    gcc-16.2.0
parisc                            alldefconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261201    gcc-12.5.0
parisc                randconfig-1001-20261201    gcc-12.5.0
parisc                randconfig-2000-20261129    gcc-15.3.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2001-20261129    gcc-15.3.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2200-20261129    gcc-12.5.0 smatch
parisc               randconfig-r2103-20261129    gcc-10.5.0 cocci
parisc               randconfig-r2105-20261129    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261129    gcc-16.2.0 cocci
parisc               randconfig-r2110-20261129    clang-17   cocci
parisc               randconfig-r2310-20261129    gcc-8.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                        ebony_defconfig    clang-17
powerpc                      ep8248e_defconfig    clang-24
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  linkstation_defconfig    gcc-16.2.0
powerpc                  mpc8313_rdb_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                       pmac32_defconfig    clang-24
powerpc                        ppc64_defconfig    clang-24
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261201    gcc-12.5.0
powerpc               randconfig-1001-20261201    gcc-12.5.0
powerpc               randconfig-2000-20261129    gcc-13.5.0
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261129    gcc-13.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261129    gcc-13.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc              randconfig-r2101-20261129    gcc-8.5.0  cocci
powerpc              randconfig-r2105-20261130    gcc-9.5.0  cocci
powerpc              randconfig-r2108-20261129    clang-17   cocci
powerpc              randconfig-r2110-20261129    clang-17   cocci
powerpc              randconfig-r2111-20261129    clang-17   cocci
powerpc              randconfig-r2300-20261129    gcc-15.3.0 sparse
powerpc              randconfig-r2301-20261130    gcc-11.5.0 sparse
powerpc              randconfig-r2302-20261129    gcc-14     sparse
powerpc              randconfig-r2303-20261129    gcc-8.5.0  sparse
powerpc              randconfig-r2305-20261130    gcc-11.5.0 sparse
powerpc              randconfig-r2308-20261129    clang-20   sparse
powerpc              randconfig-r2308-20261129    clang-24   sparse
powerpc              randconfig-r2308-20261129    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261129    clang-24   sparse
powerpc              randconfig-r2311-20261129    gcc-11.5.0 sparse
powerpc                   storcenter_defconfig    clang-24
powerpc                      taishan_defconfig    clang-17
powerpc                         warp_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261201    gcc-12.5.0
powerpc64             randconfig-1001-20261201    gcc-12.5.0
powerpc64             randconfig-2000-20261129    gcc-13.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261129    gcc-13.5.0
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261129    gcc-13.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261129    clang-24   smatch
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2102-20261129    clang-22   cocci
powerpc64            randconfig-r2103-20261129    gcc-11.5.0 cocci
powerpc64            randconfig-r2103-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2104-20261129    clang-22   cocci
powerpc64            randconfig-r2104-20261129    gcc-11.5.0 cocci
powerpc64            randconfig-r2104-20261129    gcc-12     cocci
powerpc64            randconfig-r2107-20261129    clang-17   cocci
powerpc64            randconfig-r2108-20261129    gcc-8.5.0  cocci
powerpc64            randconfig-r2108-20261129    gcc-9.5.0  cocci
powerpc64            randconfig-r2109-20261129    gcc-13.5.0 cocci
powerpc64            randconfig-r2300-20261129    clang-24   sparse
powerpc64            randconfig-r2301-20261129    gcc-10.5.0 sparse
powerpc64            randconfig-r2303-20261129    gcc-10.5.0 sparse
powerpc64            randconfig-r2306-20261129    gcc-10.5.0 sparse
powerpc64            randconfig-r2308-20261129    clang-17   sparse
powerpc64            randconfig-r2310-20261130    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-16.2.0
riscv                 randconfig-2000-20261129    gcc-13.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261129    gcc-13.5.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261129    gcc-13.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261129    gcc-13.5.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261129    gcc-13.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261129    gcc-13.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261129    clang-24   smatch
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2102-20261129    gcc-11.5.0 cocci
riscv                randconfig-r2103-20261129    gcc-12     cocci
riscv                randconfig-r2103-20261129    gcc-16.2.0 cocci
riscv                randconfig-r2104-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2106-20261129    clang-24   cocci
riscv                randconfig-r2107-20261129    gcc-13.5.0 cocci
riscv                randconfig-r2111-20261129    gcc-9.5.0  cocci
riscv                randconfig-r2301-20261129    gcc-14     sparse
riscv                randconfig-r2305-20261129    clang-24   sparse
riscv                randconfig-r2306-20261129    gcc-8.5.0  sparse
riscv                randconfig-r2309-20261129    clang-17   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    gcc-16.2.0
s390                  randconfig-1001-20261201    gcc-16.2.0
s390                  randconfig-2000-20261129    clang-24
s390                  randconfig-2000-20261129    gcc-13.5.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2001-20261129    clang-17
s390                  randconfig-2001-20261129    gcc-13.5.0
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2002-20261129    gcc-13.5.0
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2003-20261129    clang-22
s390                  randconfig-2003-20261129    gcc-13.5.0
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2004-20261129    gcc-13.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2005-20261129    gcc-13.5.0
s390                  randconfig-2005-20261129    gcc-15.3.0
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2200-20261129    clang-24   smatch
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261129    clang-24   cocci
s390                 randconfig-r2100-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2101-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2102-20261130    gcc-9.5.0  cocci
s390                 randconfig-r2106-20261129    clang-17   cocci
s390                 randconfig-r2107-20261130    gcc-14.4.0 cocci
s390                 randconfig-r2108-20261129    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261129    clang-17   cocci
s390                 randconfig-r2303-20261129    gcc-15.3.0 sparse
s390                 randconfig-r2304-20261129    gcc-14     sparse
s390                 randconfig-r2307-20261129    gcc-8.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          ap325rxa_defconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261129    gcc-16.2.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261129    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261129    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261129    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261129    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261129    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261129    gcc-10.5.0 smatch
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261129    gcc-16.2.0 cocci
sh                   randconfig-r2100-20261129    gcc-9.5.0  cocci
sh                   randconfig-r2100-20261130    gcc-9.5.0  cocci
sh                   randconfig-r2104-20261129    gcc-11.5.0 cocci
sh                   randconfig-r2106-20261129    gcc-13.5.0 cocci
sh                   randconfig-r2108-20261130    clang-22   cocci
sh                   randconfig-r2110-20261129    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261129    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261130    clang-22   cocci
sh                   randconfig-r2300-20261129    gcc-11.5.0 sparse
sh                   randconfig-r2301-20261129    gcc-13.5.0 sparse
sh                   randconfig-r2303-20261129    gcc-14     sparse
sh                   randconfig-r2305-20261129    gcc-14     sparse
sh                   randconfig-r2306-20261129    gcc-14     sparse
sh                   randconfig-r2307-20261130    gcc-11.5.0 sparse
sh                   randconfig-r2310-20261129    clang-17   sparse
sh                           rsk7269_defconfig    clang-24
sh                            se7721_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261129    clang-24
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2001-20261129    clang-24
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2200-20261129    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                randconfig-r2104-20261129    clang-24   cocci
sparc                randconfig-r2105-20261129    gcc-16.2.0 cocci
sparc                randconfig-r2106-20261129    gcc-9.5.0  cocci
sparc                randconfig-r2109-20261129    clang-24   cocci
sparc                randconfig-r2109-20261129    gcc-13.5.0 cocci
sparc                randconfig-r2300-20261129    gcc-14     sparse
sparc                randconfig-r2300-20261129    gcc-15.3.0 sparse
sparc                randconfig-r2304-20261129    gcc-15.3.0 sparse
sparc                randconfig-r2309-20261129    gcc-8.5.0  sparse
sparc                randconfig-r2309-20261130    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261129    clang-24
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2001-20261129    clang-24
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2200-20261129    gcc-15.3.0 smatch
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261129    clang-22   cocci
sparc64              randconfig-r2101-20261129    gcc-10.5.0 cocci
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2106-20261129    clang-17   cocci
sparc64              randconfig-r2106-20261129    gcc-12.5.0 cocci
sparc64              randconfig-r2107-20261129    gcc-11.5.0 cocci
sparc64              randconfig-r2109-20261129    gcc-8.5.0  cocci
sparc64              randconfig-r2301-20261129    gcc-15.3.0 sparse
sparc64              randconfig-r2307-20261129    gcc-11.5.0 sparse
sparc64              randconfig-r2307-20261130    gcc-11.5.0 sparse
sparc64              randconfig-r2309-20261129    clang-24   sparse
sparc64              randconfig-r2310-20261129    gcc-10.5.0 sparse
sparc64              randconfig-r2310-20261129    gcc-14     sparse
sparc64              randconfig-r2311-20261129    clang-20   sparse
um                                alldefconfig    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261129    clang-24
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261129    clang-24
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261129    gcc-14     smatch
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2100-20261129    gcc-11.5.0 cocci
um                   randconfig-r2101-20261129    gcc-10.5.0 cocci
um                   randconfig-r2101-20261129    gcc-12     cocci
um                   randconfig-r2101-20261130    gcc-11.5.0 cocci
um                   randconfig-r2103-20261129    gcc-9.5.0  cocci
um                   randconfig-r2103-20261130    gcc-9.5.0  cocci
um                   randconfig-r2104-20261130    gcc-9.5.0  cocci
um                   randconfig-r2105-20261129    gcc-12     cocci
um                   randconfig-r2106-20261129    gcc-9.5.0  cocci
um                   randconfig-r2302-20261129    gcc-14     sparse
um                   randconfig-r2303-20261129    clang-22   sparse
um                   randconfig-r2303-20261129    clang-24   sparse
um                   randconfig-r2303-20261129    gcc-15.3.0 sparse
um                   randconfig-r2304-20261129    gcc-8.5.0  sparse
um                   randconfig-r2305-20261129    gcc-14     sparse
um                   randconfig-r2306-20261130    gcc-11.5.0 sparse
um                   randconfig-r2309-20261129    gcc-8.5.0  sparse
um                   randconfig-r2311-20261130    gcc-11.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261129    gcc-14
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261129    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261129    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261129    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261129    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261129    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261129    gcc-14     cocci
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261129    gcc-14     cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261129    gcc-14     cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2103-20261129    gcc-14     cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261129    gcc-14     cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261129    gcc-14     cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261129    gcc-14     smatch
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261129    clang-22   sparse
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261129    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261129    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2102-20261129    gcc-10.5.0 cocci
x86_64               randconfig-r2105-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2106-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2107-20261129    gcc-9.5.0  cocci
x86_64               randconfig-r2109-20261129    gcc-12.5.0 cocci
x86_64               randconfig-r2111-20261129    gcc-8.5.0  cocci
x86_64               randconfig-r2111-20261130    clang-22   cocci
x86_64               randconfig-r2302-20261129    gcc-13.5.0 sparse
x86_64               randconfig-r2304-20261129    gcc-14     sparse
x86_64               randconfig-r2305-20261129    gcc-15.3.0 sparse
x86_64               randconfig-r2311-20261129    gcc-14     sparse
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
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261129    gcc-16.2.0
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261129    gcc-16.2.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261129    gcc-16.2.0 smatch
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2103-20261129    gcc-11.5.0 cocci
xtensa               randconfig-r2103-20261129    gcc-8.5.0  cocci
xtensa               randconfig-r2104-20261129    gcc-11.5.0 cocci
xtensa               randconfig-r2106-20261129    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261129    gcc-16.2.0 cocci
xtensa               randconfig-r2110-20261129    clang-24   cocci
xtensa               randconfig-r2110-20261129    gcc-9.5.0  cocci
xtensa               randconfig-r2111-20261129    gcc-13.5.0 cocci
xtensa               randconfig-r2309-20261129    gcc-10.5.0 sparse
xtensa               randconfig-r2309-20261129    gcc-14     sparse
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261129    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261129    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
