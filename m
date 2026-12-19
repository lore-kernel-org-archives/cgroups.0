Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646041;
	b=vsRd57IW0RrfKyRt5AFBK4Fes6AI7UYWJyj3mOQhShALdQ9VnELzFXwJhQcYQZFiaJ9V
	 i9XNskTOrnWlqJ36qkaFjxqYumXDxP349L4FlJ2zSZhJMCGBVUGVJx8+Xb1vD1B98HbwF
	 bpvAwTw94CQkTh7KcmsbrvmXPv1VCnlJ8qQ1MDXjjKB6rh76oJaQnxkTI2Gehty136zjL
	 jVWYMiVeSXAV/TLPaRaFy1laH3OXpgYrW9FEa+xMYKF/+5+v47bsXD1DlI1I8RtVg7Wwr
	 uXHOu74QzOvoKqEBCsMynXwF+rRnyoyI+gYGgkRHcEofQLkHaVwtOuyH3G0P3P4+VVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646041;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=R20KYXWIJ1hW3niVIlWTFwXtyZJ2FpO3V7lQswWBfaQ=;
	b=VCGJfYcMT30IsdyKjpGOo4cyqpZ8du1eva0YZJ+SZOVAyQYuPqSODxW3If/ir4lTjsCA
	 bxRab/eDVGlhF3HTSLNSe4fcBBOtStyoD0nHkz09s/bjpWXJ25AOC3MNSLg4iufpWbYDp
	 nDZZHEGw2sCC2lSS9Qt4orPzDp899546r8KR3kklyN5OY9lION1s4ytxxOdI/AgLOiVNM
	 rZHH8OZmb7VVmjjXCp4Jn96VuaZpQAnOC0sDmfTT+cgUsUoF9rIvgtkamWFq6ylVDsBc2
	 QoiKJSIKclly8hwWPGJ0mfky1MywxqXfY0qF2r9oA+s4oVnm/KVrb+1MfFRCpnhCnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hPtdXmKU;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFE9606A32D;
	Sat, 19 Dec 2026 02:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hPtdXmKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797646040; x=1829182040;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cF1nVNSoTPum0EBaAoQ4eRjKwL+u4Pg/g/PKYeHtTc4=;
  b=hPtdXmKUUcz53EEs85GhO9WGx8CEsVgt/ds/1wBTMTQtIhU3s86KDCOB
   dnPMbDXpAd1VJqyvwjGg1iGDJBfj54ICGcsOYPxn14gjr8aWzKO5HluCS
   8d7gz8OiQygceRBzZn2DdDjyr5VQKfh/Tj7h222gjbw5gjPyDRANQnB/n
   D9YG8vGTZH+ciOUOspkoK3qL9RwLpM2sj+bzBng0eRSyiD2GF/6xGroMS
   2lDD93QkKyzrtXbda2ubKBUtlrkk81QFr7ylHhvq5z1YCi48N7PbB+qrv
   xpro5h/30j+eFVJZKNDmITuwGc9q+Rjfu9zjum8RcTfMxgui8wyARdOqe
   w==;
X-CSE-ConnectionGUID: M/zOwpfnTni7WXaX6VBkcw==
X-CSE-MsgGUID: /B7jdE3XS2aU6Ha6jUoXKg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="194096"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="194096"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:07:19 -0800
X-CSE-ConnectionGUID: wwGssOBKQmqz3rRkXAoN/g==
X-CSE-MsgGUID: W3S4dfA4SjOsE7YTHR813A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18075190"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 18:07:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xejqp-000000004nN-0MDH;
	Sat, 19 Dec 2026 02:07:11 +0000
Date: Sat, 19 Dec 2026 03:06:42 +0100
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
Message-ID: <20261219030043.hJZOHBXO-lkp@intel.com>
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
config: openrisc-defconfig (https://download.01.org/0day-ci/archive/20261219/20261219030043.hJZOHBXO-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219030043.hJZOHBXO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219030043.hJZOHBXO-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/asm-generic/bug.h:7,
                    from arch/openrisc/include/asm/bug.h:5,
                    from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/linux/cpumask.h:10,
                    from include/linux/smp.h:13,
                    from include/linux/sched/clock.h:5,
                    from kernel/sched/build_policy.c:16:
   kernel/sched/rt.c: In function 'sched_rt_proc_warning':
>> include/linux/once_lite.h:29:10: error: expected expression before '{' token
      29 |         ({                                                              \
         |          ^
   include/linux/once_lite.h:11:9: note: in expansion of macro 'DO_ONCE_LITE_IF'
      11 |         DO_ONCE_LITE_IF(true, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   include/linux/printk.h:650:9: note: in expansion of macro 'DO_ONCE_LITE'
     650 |         DO_ONCE_LITE(printk, fmt, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~
   include/linux/printk.h:669:9: note: in expansion of macro 'printk_once'
     669 |         printk_once(KERN_WARNING pr_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~
   kernel/sched/rt.c:2864:9: note: in expansion of macro 'pr_warn_once'
    2864 |         pr_warn_once("%s", msg);
         |         ^~~~~~~~~~~~
   In file included from kernel/sched/build_policy.c:52:
>> kernel/sched/rt.c:2861:17: error: called object is not a function or function pointer
    2861 |                 "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   kernel/sched/rt.c:2860:21: warning: unused variable 'msg' [-Wunused-variable]
    2860 |         const char *msg =
         |                     ^~~


vim +2861 kernel/sched/rt.c

  2856	
  2857	#ifdef CONFIG_SYSCTL
  2858	static void sched_rt_proc_warning(void)
  2859	{
  2860		const char *msg =
> 2861			"sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  2862			"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"
  2863	
> 2864		pr_warn_once("%s", msg);
  2865	}
  2866	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
