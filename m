Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648502;
	b=hW9/5PS5IHoubz7MVruEZvrlDg6hPjhC+K3Y0naHoyNqSPw0v0CCVj0psRpM0Qn7nGTx
	 RpOGw3EAT8sUxAfpmqTLZrVQHAcXrngbhpwCMwdTo1MPoFpnrwxm0vZLU14FHZCC7/VEl
	 kvQYfsekoMQRbXWvj51sgmwsvueCfjOk+4SMDfMC7COghNVfhmPf0t1Vhz6kWVFn2dj7O
	 amMkvM1p/r+z3Qhak4bofWix+cb+i+9bYeq8reWF6ybP/GpuzQHqVV+LJzzmk6TmU8hLv
	 Nyz/bLpS4LWYREH6zFeSotS0KZC6L2yuqJHlZyAcEA5iCCuhPwXU2HBiH7xxav9H1Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uCL/ZIVAc61AC4fr/3y13V4MZarMOMhlprOJhYuW4nw=;
	b=sLauHGUqFHvodpTkQCqR3N3FTzNNl/D4I+ZNJRFor+9HbYA42nEkGD2+yRiKZgoUxsT9
	 yT0z32+jhGSPquqcZOTbTPMIAFyXYj+uKiyG8lbRUq+rG7Mm+1WojH3pmGuLeY3hrh2S4
	 LnyVK0Xq9RHjpz+fdNngDp7QwtfkPC7XM6Z76c51qgJ9pu+0J0EpgggNRFI5FHiP44wcJ
	 fSLpRxmHjvP1VtUUOXOQqhJe/EHwKF0f5fGTFj3HWF2Xbnq6SbziHuwAXKEUJk8y/fksN
	 NQ/VEJMXcAAl3cadKQnx1B5dA+/o219PjW6MoyxBgC8yCNjSRTYwHw9SwTlzb9sQ0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4qxUkl0;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95252606A32D;
	Sat, 19 Dec 2026 02:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95252606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4qxUkl0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797648502; x=1829184502;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uCL/ZIVAc61AC4fr/3y13V4MZarMOMhlprOJhYuW4nw=;
  b=k4qxUkl0ehTnNnoAvrGh7bjFlXTJbG7ReKVtsR53RbO2XVWkUdpHffzm
   N9Pkg0nX6ngsD4eofnw9rGKIOUDfKhTrzDIHZqdoiAS+5+GCCrvuBW21H
   DZ06pekwmz1UggNu3H+fMggrYk4z9n7m7jYxPgX+HzJNNMEjRsrA+4glV
   auRikxCjtEOIbnF+oXldsbT2GLPLTgO1xPYze5JRxao/5xbsPSJHOGa9J
   7Ygwd6bAaqyX0ZguRqq4r+L41kNfLgOQste3RQJ1xk2QePeUrCT2e959p
   LaBbo5OJyGLc7SpPfOQ0YpV45BIJQ+Te0BOrzfTSWZL2yfYV6YT9Y19XA
   g==;
X-CSE-ConnectionGUID: Kh9XNnDNS0y62Hu8uM/i3Q==
X-CSE-MsgGUID: Xrn6XMamQMSIYwZBNQCapA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6737627"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6737627"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:48:21 -0800
X-CSE-ConnectionGUID: ygZWdfLxQKizOkn0MyQB4g==
X-CSE-MsgGUID: V5JFXscRTO6NuO4DCsJmVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="20147601"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 18:48:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xekUW-000000004oz-2q8R;
	Sat, 19 Dec 2026 02:48:12 +0000
Date: Sat, 19 Dec 2026 03:47:58 +0100
From: kernel test robot <lkp@intel.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>
Subject: Re: [PATCH v9 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <20261219034518.Z7yezPPw-lkp@intel.com>
References: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on 225ee624ae3a8f070d51f99429a895faa3de765c]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261218-191312
base:   225ee624ae3a8f070d51f99429a895faa3de765c
patch link:    https://lore.kernel.org/r/20261218-sched_dl-v9-2-df55d88fc581%40linutronix.de
patch subject: [PATCH v9 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219034518.Z7yezPPw-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219034518.Z7yezPPw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219034518.Z7yezPPw-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:52:
>> kernel/sched/rt.c:2864:2: error: expected expression
    2864 |         pr_warn_once("%s", msg);
         |         ^
   include/linux/printk.h:669:2: note: expanded from macro 'pr_warn_once'
     669 |         printk_once(KERN_WARNING pr_fmt(fmt), ##__VA_ARGS__)
         |         ^
   include/linux/printk.h:650:2: note: expanded from macro 'printk_once'
     650 |         DO_ONCE_LITE(printk, fmt, ##__VA_ARGS__)
         |         ^
   include/linux/once_lite.h:11:2: note: expanded from macro 'DO_ONCE_LITE'
      11 |         DO_ONCE_LITE_IF(true, func, ##__VA_ARGS__)
         |         ^
   include/linux/once_lite.h:29:3: note: expanded from macro 'DO_ONCE_LITE_IF'
      29 |         ({                                                              \
         |          ^
   1 error generated.


vim +2864 kernel/sched/rt.c

  2856	
  2857	#ifdef CONFIG_SYSCTL
  2858	static void sched_rt_proc_warning(void)
  2859	{
  2860		const char *msg =
  2861			"sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  2862			"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"
  2863	
> 2864		pr_warn_once("%s", msg);
  2865	}
  2866	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
