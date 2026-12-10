Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895530;
	b=NNnT0qFYdDjNcsog+tLMSkAKRWP6fUNj3Q2/Z2BMh181jSKaf8jLrLDVrIDGgz7Q8uP6
	 GXEFSSYgSxQ4bzH4Q/HOUgCQjRzlJxeDxnIYd6lKIAAElim+a0Yk+UVDkmj+4VQDsyLVx
	 YYlQzmkA3huSrPq2VuTZzlBEcdgmtswSxAqlXl1/LErKvulCFjVv/0aIWqrwa7+TG80df
	 nkXtVw0Y1FQxiicivxpN0DkTLp3tD9ALwp6EeI04AB4fxkptvBNRVvjJTen2SKRVpjlkA
	 TYhvJxuJ4vVPP14Yd/gCc0NV/Ylku9HlCwmBlV0iCDgurgYqrcyVdLtUfPYjGqStedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895530;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=77OgKEOo0fNprH/c4iPgGMgOnlH1OUoazM6CADB1u+M=;
	b=R1uY7kDyfIK98SQZxEHVXFdJ0vhrdLALkisqT4sHip0evlRcwWZYzVgDcFg8fSmZ1FlO
	 c6yy7lZL6pjEemosr7PvL2eQsCYf1s2UICOH11gze1FpalPhlGNKs9zImOMrfMjLtkyqb
	 +K3XWulP9YTP6zkP2jQaCkfTPFsiTa0wO/Kx58WN+0KwJ51L+Cf8AevsD2WKZCDqL85lV
	 GOQEAJ1yzgqbLu4Pn9CtCosaOV1NhwN0roliItGJntDBs5+P8rbOwy637pdOHdOvg43M9
	 dKWRfH3w+IDtm/xsdcKVG6ExhJCfHOC4FLf5/bAzX0II9nf4+UuAf+8I5uYCGxyng8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBgN8X+I;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A10A606A33F;
	Thu, 10 Dec 2026 09:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A10A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBgN8X+I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895529; x=1828431529;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=77OgKEOo0fNprH/c4iPgGMgOnlH1OUoazM6CADB1u+M=;
  b=kBgN8X+IBiHyedda2W3CrJc1Y5c/emAatowEB7XBhMMp8x4ZRozg7w/n
   ImjCUH69C2wtoJrl+3cn0kowbOXnXN5wNaHpf5Bt+t+2upmBpqETEK/lQ
   Trwd1n++yVhQ6QQ2q8LqdTfyNGo8q4Hs5r5u8u+fIHYZ7IaxI/4/yDqKD
   kICvTiCan7Kd/gP9sa0vm6KIODRtO090PmvYhLoR0xEBIIMRa1QdLsIZp
   HiG4ouhA9o9h6q8vw8VILkLZTkt86f5yAiVuS7HGyQCzN4fhmNulhlYiA
   YlqqWc4dNoi0FhrlwGnAlDuzv2zLVEn5rJOT5hXV/eYD9zmuiGwC8sHQq
   A==;
X-CSE-ConnectionGUID: Sem/VGLDRwm3PNP3R2+2aQ==
X-CSE-MsgGUID: MRaW2J7PTK+EPRo3hYjtgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5912169"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5912169"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:38:48 -0800
X-CSE-ConnectionGUID: cn9qW9VzSlO1dfu8t1QWZw==
X-CSE-MsgGUID: acXkiarsQOGuqc9sWZ2evg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17493707"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 10 Dec 2026 01:38:42 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbabl-000000005WJ-3FUH;
	Thu, 10 Dec 2026 09:38:37 +0000
Date: Thu, 10 Dec 2026 17:38:06 +0800
From: kernel test robot <lkp@intel.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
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
Subject: Re: [PATCH v5 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261210173208.cgEj7nJe-lkp@intel.com>
References: <20261209-sched_dl-v5-2-2a3fa8558f35@linutronix.de>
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
In-Reply-To: <20261209-sched_dl-v5-2-2a3fa8558f35@linutronix.de>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261209-125932
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261209-sched_dl-v5-2-2a3fa8558f35%40linutronix.de
patch subject: [PATCH v5 2/7] sched: Move DL's admission control to sysfs
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261210/20261210173208.cgEj7nJe-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210173208.cgEj7nJe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210173208.cgEj7nJe-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:58:
>> kernel/sched/deadline.c:4282:2: error: member reference type 'struct mutex' is not a pointer; did you mean to use '.'?
    4282 |         lockdep_assert_held(sched_dl_update_lock);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:288:22: note: expanded from macro 'lockdep_assert_held'
     288 |         do { lockdep_assert(lockdep_is_held(l) != LOCK_STATE_NOT_HELD); __assume_ctx_lock(l); } while (0)
         |              ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:252:52: note: expanded from macro 'lockdep_is_held'
     252 | #define lockdep_is_held(lock)           lock_is_held(&(lock)->dep_map)
         |                                                             ^
   include/linux/lockdep.h:282:32: note: expanded from macro 'lockdep_assert'
     282 |         do { WARN_ON(debug_locks && !(cond)); } while (0)
         |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
   include/asm-generic/bug.h:155:25: note: expanded from macro 'WARN_ON'
     155 |         int __ret_warn_on = !!(condition);                              \
         |                                ^~~~~~~~~
   In file included from kernel/sched/build_policy.c:58:
>> kernel/sched/deadline.c:4282:2: error: cannot take the address of an rvalue of type 'struct lockdep_map'
    4282 |         lockdep_assert_held(sched_dl_update_lock);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:288:22: note: expanded from macro 'lockdep_assert_held'
     288 |         do { lockdep_assert(lockdep_is_held(l) != LOCK_STATE_NOT_HELD); __assume_ctx_lock(l); } while (0)
         |              ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:252:45: note: expanded from macro 'lockdep_is_held'
     252 | #define lockdep_is_held(lock)           lock_is_held(&(lock)->dep_map)
         |                                                      ^
   include/linux/lockdep.h:282:32: note: expanded from macro 'lockdep_assert'
     282 |         do { WARN_ON(debug_locks && !(cond)); } while (0)
         |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
   include/asm-generic/bug.h:155:25: note: expanded from macro 'WARN_ON'
     155 |         int __ret_warn_on = !!(condition);                              \
         |                                ^~~~~~~~~
   2 errors generated.


vim +4282 kernel/sched/deadline.c

  4271	
  4272	#define SCHED_ATTR(_name)					\
  4273		static struct kobj_attribute sched_attr_## _name =	\
  4274		__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
  4275	
  4276	DEFINE_MUTEX(sched_dl_update_lock);
  4277	int sched_dl_try_boundary(int runtime, int period)
  4278	{
  4279		u64 runtime_ns, period_ns;
  4280		int ret;
  4281	
> 4282		lockdep_assert_held(sched_dl_update_lock);
  4283		if (runtime) {
  4284			if (runtime < 0)
  4285				runtime_ns = RUNTIME_INF;
  4286			else
  4287				runtime_ns = (u64)runtime * NSEC_PER_USEC;
  4288		} else {
  4289			runtime_ns = sysfs_dl_runtime;
  4290		}
  4291	
  4292		if (period)
  4293			period_ns = (u64)period * NSEC_PER_USEC;
  4294		else
  4295			period_ns = sysfs_dl_period;
  4296	
  4297		if (runtime_ns != RUNTIME_INF) {
  4298			if (runtime_ns > period_ns || runtime_ns > MAX_BW)
  4299				return -EINVAL;
  4300		}
  4301	
  4302		sched_domains_mutex_lock();
  4303		ret = sched_dl_global_validate(runtime_ns, period_ns);
  4304		if (ret) {
  4305			sched_domains_mutex_unlock();
  4306			return ret;
  4307		}
  4308	
  4309		sysfs_dl_period = period_ns;
  4310		sysfs_dl_runtime = runtime_ns;
  4311	
  4312		sched_dl_do_global();
  4313		sched_domains_mutex_unlock();
  4314		/*
  4315		 * After changing maximum available bandwidth for DEADLINE, we need to
  4316		 * recompute per root domain and per cpus variables accordingly.
  4317		 */
  4318		rebuild_sched_domains();
  4319		return 0;
  4320	}
  4321	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
