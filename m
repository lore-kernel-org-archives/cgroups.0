Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341002;
	b=ZwNnGbyL2bgQcyb3P5mcXWs4GiA6F10gH/K8uBq0p0ms8MUQCyNqBjG+/5eUzCgrgvd+
	 7dCCBf/Wdz7nD+zkvQMJ2dJLIvcDI8CkI/JfCVdFFZjkCNtN6v33+qFfHg4QG/jmSLdKh
	 t08MBvgeV3EoDgegYurHEkLGAfxSIMySV96Sk/Pu8neDNOUux4t23fIcwF92g8+6Ma7eF
	 +RtOBIytQJtotrjBF1j2TR+4UiE5uiTTdqyXsT2pq++R4aDghNSUni4IX/V3nCAIE+Bt8
	 tBKVZO0KvHm26lWs8EtE1lksie3Olk/2C8ShBhNxqWtwq8VD5F1zScr1XVoK5mwog2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341002;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xBDp1CbpqIKFIz7AgyW4BR5YW1aEJelE2xCgb42GGYw=;
	b=J2LvyCv6jhz0tAXHy2rgVQoJtkmPOTY/CcwggXrs5kiDXChEDb5VXISEofv6UATyhyFE
	 bqyhS0sxpiCOVg/r1uztgAJ/H49E4JZxZPLvotwurCeMlVHNvBKNciA/n3bvkSV3FWMfN
	 L7h5oSgmEa9NJxUgxQZvTey1hYcXM07nwwOQQoIY+fDqIS4tDJb7gS/myCAM4GKIM1Wiw
	 a31Xo1ZNof2e8zxQ+zOgzbVG/vtiFZ5jrausVoGN8SLKstM4Jtj8vDAssUTPUd88B2Pub
	 q5YH9QJws61Is6yM781wFlZoSfausEEg8TBwmxfRgjkJ4MhmiBTHpOwgzUFrABK9xmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZYgi+iTC;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A994606A31F;
	Tue, 15 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A994606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZYgi+iTC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341001; x=1828877001;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xBDp1CbpqIKFIz7AgyW4BR5YW1aEJelE2xCgb42GGYw=;
  b=ZYgi+iTCjIfm66zfqKWtJHdvgUTkRUi550ZpHV8MgK3xobfOJOurLj9R
   pmsuECadE81V/E/YO6UqRQay0ZGsWsCBsaiJqoI0Z8RgTf04TMQnsionb
   srJgZiLoaGSdoomPlM/x2yu2lUxFnNS8LYiCXrN8heKzcSz0ACm13u7f5
   SdlxuAvIXDbO+LpuNrH61DNSkwW9Csl5uhE5UCUVPQa1CqIxX7c9H3CtZ
   jZzkLPX69w8gS5sjqUj/yEJ2ukHhfIWBaEPAOH1zG3VAcOOB8aqhWBMjG
   hmFg8W42kxp0SdSNNErThTY8ZIfFGkE3rTppC4ToUER9Flo5jvGjHlzmc
   w==;
X-CSE-ConnectionGUID: CkJdYD9OS5mpECvO6GCcEw==
X-CSE-MsgGUID: lElpXEq+QPy5eqHmv1tjOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6324564"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6324564"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:23:20 -0800
X-CSE-ConnectionGUID: jDVb0QUmTsSR7vjtv6Nw2A==
X-CSE-MsgGUID: +e4nHvf3TTmOhUnSE4SMyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17217364"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 05:23:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdSUo-00000000J4F-1XNR;
	Tue, 15 Dec 2026 13:23:10 +0000
Date: Tue, 15 Dec 2026 21:22:41 +0800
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
Subject: Re: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261215211023.dGpgLg9P-lkp@intel.com>
References: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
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
In-Reply-To: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261214-172915
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261214-sched_dl-v7-2-7f8335bb9521%40linutronix.de
patch subject: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215211023.dGpgLg9P-lkp@intel.com/config)
compiler: clang version 21.1.8 (https://github.com/llvm/llvm-project 2078da43e25a4623cab2d0d60decddf709aaea28)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215211023.dGpgLg9P-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215211023.dGpgLg9P-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:58:
>> kernel/sched/deadline.c:4303:8: error: call to undeclared function 'sched_rt_global_validate'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    4303 |         ret = sched_rt_global_validate(period_ns, runtime_ns);
         |               ^
   kernel/sched/deadline.c:4303:8: note: did you mean 'sched_dl_global_validate'?
   kernel/sched/deadline.c:3855:12: note: 'sched_dl_global_validate' declared here
    3855 | static int sched_dl_global_validate(u64 period, u64 runtime)
         |            ^
   1 error generated.


vim +/sched_rt_global_validate +4303 kernel/sched/deadline.c

  4270	
  4271	#define SCHED_ATTR(_name)					\
  4272		static struct kobj_attribute sched_attr_## _name =	\
  4273		__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
  4274	
  4275	DEFINE_MUTEX(sched_dl_update_lock);
  4276	int sched_dl_try_boundary(int *period, int *runtime)
  4277	{
  4278		u64 period_ns, runtime_ns;
  4279		int ret;
  4280	
  4281		lockdep_assert_held(&sched_dl_update_lock);
  4282		if (runtime) {
  4283			if (*runtime < 0)
  4284				runtime_ns = RUNTIME_INF;
  4285			else
  4286				runtime_ns = (u64)*runtime * NSEC_PER_USEC;
  4287		} else {
  4288			runtime_ns = global_dl_runtime();
  4289		}
  4290	
  4291		if (period)
  4292			period_ns = (u64)*period * NSEC_PER_USEC;
  4293		else
  4294			period_ns = global_dl_period();
  4295	
  4296		if (runtime_ns != RUNTIME_INF) {
  4297			if (runtime_ns > period_ns || runtime_ns > MAX_BW)
  4298				return -EINVAL;
  4299		}
  4300	
  4301		sched_domains_mutex_lock();
  4302	
> 4303		ret = sched_rt_global_validate(period_ns, runtime_ns);
  4304		if (ret) {
  4305			sched_domains_mutex_unlock();
  4306			return ret;
  4307		}
  4308	
  4309		ret = sched_dl_global_validate(period_ns, runtime_ns);
  4310		if (ret) {
  4311			sched_domains_mutex_unlock();
  4312			return ret;
  4313		}
  4314	
  4315		if (period)
  4316			sysfs_dl_period = *period;
  4317		if (runtime)
  4318			sysfs_dl_runtime = *runtime;
  4319	
  4320		sched_dl_do_global();
  4321		sched_domains_mutex_unlock();
  4322		/*
  4323		 * After changing maximum available bandwidth for DEADLINE, we need to
  4324		 * recompute per root domain and per cpus variables accordingly.
  4325		 */
  4326		rebuild_sched_domains();
  4327		return 0;
  4328	}
  4329	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
