Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901850;
	b=vSWeeq5X7NQqKN1lJ/wJ/b74MGQT1fPpey8Z5N1avGSMhNyETo1mz0dbOyFlyOyMqPUC
	 ULqHsxWp2a43IPr8nTVYfpdthmZ6wTYFCcqr8SpiEcVtnoaJoVOmLPVAttrouBLOmEN+l
	 4065w6ujj/T8h4tk/LNX56HmnaJawH08k6Pcr9tszUBacp6KAUmC+aoryOH6GKtLP9UM+
	 BEqhpmiXMkmuUankb9kMxix7PZhaIZ8m6/kEVzxVCnUWiBxRKU0J8yu4CfIQ9HM8KZjrY
	 AogZgrITm68j8rCq2JwF8rsbsheP34+e+a4WtK7jghqAoGhqjBUNHeTORCzXogXA5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PvVjRwQAfS+fF4Gxh4N1rHnWdnHNcKp9kYbsP2FTxyg=;
	b=rs0u6kiBt6iib5McgvpJkc7aRdspCS+8hmSdAgj5a4DrnNbq068g0gtamSTSqa9JH9lA
	 U+2ljBaa6Iq/yOjvJHeesNBscTaHIjckMBAfpBdH2lux4v1fc3l/eQxCn4RRDjY6tzr3k
	 C4VQ4uuQkC++OacqR8/yB53CCWE9PAZfOIq4HxXqI4QfDGNGjG/C0fOuvizA8eAnwAEHh
	 7qE/PEQ9g2XAhdXVJPVYX16UOdoATn7ygrqhCxLtOVLfMH0MWCwllp8J27xH/ke9MBvuw
	 CBpbujBmNwhfM2lfrxA8njzbngs2G2fMpdQEPrLmoU3tjsAlJ/87r2naty1BxOJKKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gxK+NyXB;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEDA606A325;
	Thu, 10 Dec 2026 11:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gxK+NyXB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901849; x=1828437849;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PvVjRwQAfS+fF4Gxh4N1rHnWdnHNcKp9kYbsP2FTxyg=;
  b=gxK+NyXBLJhsB8Yu8oKmEKixOqy0Sn8zJ3H2nrNvibTsWc+Vmd6d6a77
   qbIkKF2BrYyT5wa6Ehp7ST9peDU69aegT73lvIjfwyiDT4Z4CMutfl7XB
   VvlQJIU92CDhZHEK6QqCwwpx55YiQnhiam2hUy4oLZ852zrveXkW1sd0O
   65OjRfRUusIySdiuDNg+flW4tl6rFSTCkQxJ/LnHU1IeRYBx0rpraX/9N
   3R/wHGfRqHz+7uz1G06gSfBc8xHy0jH0+HWElS3jxGLEmjEVt1arpzcEM
   R/9ouEKDygrVSxfxvblKiCG8OudY2vkuf5a54By00N1Iq6g4v9BU/bsM5
   Q==;
X-CSE-ConnectionGUID: HvmyTee4QkCMjvQQXjAVeQ==
X-CSE-MsgGUID: 3drnVDkETuuUjDVLJgjSLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5839428"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5839428"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:24:09 -0800
X-CSE-ConnectionGUID: VclnmB1nR5O8Ddbqheea6w==
X-CSE-MsgGUID: dog7buFDSc2gdLdHZKuDCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17292928"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 10 Dec 2026 03:24:03 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbcFi-000000005r5-2qQP;
	Thu, 10 Dec 2026 11:23:58 +0000
Date: Thu, 10 Dec 2026 19:23:20 +0800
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
Subject: Re: [PATCH v5 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261210190818.PfCDaIOc-lkp@intel.com>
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
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261210/20261210190818.PfCDaIOc-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210190818.PfCDaIOc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210190818.PfCDaIOc-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/linux/cpumask.h:10,
                    from include/linux/smp.h:13,
                    from include/linux/sched/clock.h:5,
                    from kernel/sched/build_policy.c:16:
   kernel/sched/deadline.c: In function 'sched_dl_try_boundary':
>> include/linux/lockdep.h:252:61: error: invalid type argument of '->' (have 'struct mutex')
     252 | #define lockdep_is_held(lock)           lock_is_held(&(lock)->dep_map)
         |                                                             ^~
   arch/sh/include/asm/bug.h:69:32: note: in definition of macro 'WARN_ON'
      69 |         int __ret_warn_on = !!(x);                              \
         |                                ^
   include/linux/lockdep.h:288:14: note: in expansion of macro 'lockdep_assert'
     288 |         do { lockdep_assert(lockdep_is_held(l) != LOCK_STATE_NOT_HELD); __assume_ctx_lock(l); } while (0)
         |              ^~~~~~~~~~~~~~
   include/linux/lockdep.h:288:29: note: in expansion of macro 'lockdep_is_held'
     288 |         do { lockdep_assert(lockdep_is_held(l) != LOCK_STATE_NOT_HELD); __assume_ctx_lock(l); } while (0)
         |                             ^~~~~~~~~~~~~~~
   kernel/sched/deadline.c:4282:9: note: in expansion of macro 'lockdep_assert_held'
    4282 |         lockdep_assert_held(sched_dl_update_lock);
         |         ^~~~~~~~~~~~~~~~~~~
   In file included from kernel/sched/build_policy.c:52:
   kernel/sched/rt.c: At top level:
   kernel/sched/rt.c:12:18: warning: 'max_rt_runtime' defined but not used [-Wunused-const-variable=]
      12 | static const u64 max_rt_runtime = MAX_BW;
         |                  ^~~~~~~~~~~~~~


vim +252 include/linux/lockdep.h

f607c6685774811 Peter Zijlstra 2009-07-20  251  
f8319483f57f1ca Peter Zijlstra 2016-11-30 @252  #define lockdep_is_held(lock)		lock_is_held(&(lock)->dep_map)
f8319483f57f1ca Peter Zijlstra 2016-11-30  253  #define lockdep_is_held_type(lock, r)	lock_is_held_type(&(lock)->dep_map, (r))
f607c6685774811 Peter Zijlstra 2009-07-20  254  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
