Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869069;
	b=oPJHCopkN7vA2w68YYEDM4H8MZUP/Vvt2rqB5KSqlIZ9G0Qu4Umpl4ih+fmirYnFIdxW
	 5FUZf1j1/dA6yMlTi7158q7uMOt62VbUd9h+HRsUXJnWBUUonRBTsM+PAi91avJ9E2xEt
	 9adMBtATv8LWTmrxwmKVyamdwWqD3R90zzCF0KSHdqO7tfFfVNhGMsA1ezjmm8oLqZ8gT
	 ts9RkYegZPHNlvNiHON61envVoork4BBQgQgqfWt0aawreFJ0PCpEIx/fZDBQWOh2+smb
	 YmHhhaUqdFMU78UBL13VFbNlrM7C3KxVZUgoz2nUSSbtC75GtCvOf0wAbVSahp2hx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iH36DIALvnuHIffonvF7UwNZzsNWA/7FmCIxVaTPyVw=;
	b=Oy9N2+JEcVyxnEVL1t1SFHziE1xu9WURpHYMWmIZQtbRQdg47MTLbiLj/INXvuxBwaWz
	 7IL7VACkcI1KozWbZnziCYfjp2NGSFEUF7MObOqedlW7JtF8K3MN9bKwJL2mAQqKwW56t
	 XQK4+PpNGeW/o7H+2A7f4IWFWlq5sNjZqu+Zhmbk3AzSoAam5acBIahNh20LC8KZEEpNs
	 /pSukR5Qmm/UVfYfQk+yavfilsRB3vqOrZrHZYXTX9y6JAhKS0ZXt78ebnT+DnOeaz1Sj
	 glTJpcrmoj6Z0r9lBh76L7PTj2mKW8JhMpJurvaygoziwTHUdVnNloQsPUJJ4MMHQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3GKCDfG;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA95606A31D;
	Thu, 10 Dec 2026 02:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3GKCDfG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796869068; x=1828405068;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iH36DIALvnuHIffonvF7UwNZzsNWA/7FmCIxVaTPyVw=;
  b=e3GKCDfGHKXbcdSKhfzSlzvazDOjWXT71zJlfBPvSfHHO9JYhjuIWAvN
   6k4HOrsDk6ZJIfTZIXWyN9bClDYIyy/V2dWj/et6jPEFEhOoXkhvCnRax
   +1a3wg6wUHrquhDF45emGYp2ZqKa0s2KQ2BbtSsUR8CB6llL3hFjJ3Ibq
   MbcQZrm8CvB1o58nabKEYxoZ+ryVGIdLxmfX+iL2dF58w/gGxExhkqHwf
   AczNjhpPDM8mN2p0raKZB4/SwDOX2ohsoCKSuMYzLPvsyYVFv1JswO6Gd
   o/GVV2yZ2gKN75Ls8Kp7mUUnHq49rlIMSkuziOhxAFoL2K7VT3ZJc925R
   A==;
X-CSE-ConnectionGUID: 0ztUtDYpTRiYUlDyuKo5Zw==
X-CSE-MsgGUID: Ugmsu0bhTLW86FnkvVo4ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5875718"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5875718"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:17:47 -0800
X-CSE-ConnectionGUID: JwNwz11ZSRGLtU9M10cPWg==
X-CSE-MsgGUID: jhJag02hSxC3MtONrrWj8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15668875"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 09 Dec 2026 18:17:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbTj1-000000004VH-2LpG;
	Thu, 10 Dec 2026 02:17:39 +0000
Date: Thu, 10 Dec 2026 10:17:06 +0800
From: kernel test robot <lkp@intel.com>
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <20261210100239.wTsbEqh2-lkp@intel.com>
References: <20261209165525.3433580-7-shakeel.butt@linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209165525.3433580-7-shakeel.butt@linux.dev>

Hi Shakeel,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 84e7509ec95215c0b1de8318a69a3800e7f91581]

url:    https://github.com/intel-lab-lkp/linux/commits/Shakeel-Butt/cgroup-kill-a-child-forked-while-cgroup-kill-runs/20261209-085518
base:   84e7509ec95215c0b1de8318a69a3800e7f91581
patch link:    https://lore.kernel.org/r/20261209165525.3433580-7-shakeel.butt%40linux.dev
patch subject: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261210/20261210100239.wTsbEqh2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210100239.wTsbEqh2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210100239.wTsbEqh2-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/cgroup/cgroup.c:2772 function parameter 'src' not described in 'cgroup_subtree_migrated'
>> Warning: kernel/cgroup/cgroup.c:2772 function parameter 'dst' not described in 'cgroup_subtree_migrated'
>> Warning: kernel/cgroup/cgroup.c:2772 expecting prototype for cgroup_migrate_execute(). Prototype was for cgroup_subtree_migrated() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
