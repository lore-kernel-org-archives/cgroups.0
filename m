Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017225;
	b=HlmK8fECQmOdEjR8+ezpbQlzghaMQPh8TUVEfTKM+/YJ74gCkNNf/tDvrLVh83b0leN4
	 XVoyspD8OLfpFosCYuM6jh/YQ9k0Oo1sC3KndP0lzGZIUQYtzSmLuXD9N6/dwFVXlQTO0
	 waWmEkGVqhoBVSU7zcW8vrCxHy0OXepui61XSRTtAX9DvyTZJr35GZWpGNb3yAyDi4bxN
	 PAW3vyBd4/3Y6kein8W3kVV/URblDZ4IQWCrGzAbyyrOOYX11o/jyulgJz/bl6g45zXu2
	 3xicYXXe01rvG8AFIwdDxJy9p3ugW2i5TDIIhetL/HXlWoKRHytIv1MhgEwQJgyWavw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
	b=G8vxqo4J75T2Dfy47nLaGVmzmeqEYaj2E5b/YaliaWBDl7vjkEosqOwUx7vyBqRfSaPr
	 DLq/d3Wlmq0BnmK/hH7f5TpPyblpHRaMyX3bfSai8KgDPED72/ek1DAStQpC8XpsgmU6D
	 VrTZ173fP7ossAUev95WMty0uvTUY5hLrh23KwVnanXzjQed8zr+xn6d4zVSZwYmxmMZR
	 c8diICLQMAjw4W+kNdQPYitzdcSANrRWrtSWiygVajgrsR3aLemfOSyBnrR4H7Q9acHIX
	 8ZdzfY+8ZPtB6veDQNJ1GIjN5TRajZosIm4aNpct8fCW/zmqSh3QbfIV8hEaDW42Ucg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL5tDx9u;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA08606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 19:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL5tDx9u
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so10256635e9.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 11:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017223; x=1797622023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
        b=iL5tDx9ulRj/uT/zxKvGakVNVR3b0mWUwxioirOUi3UODrjnGz5ePrqFuB+CLd1F+6
         cS8emUIKUkK2fBPaGxOXnVdYNzsmsez6Hifd2vTfktawMdKNrCxJu7pwCClEn3l/AGEL
         8ysOAW6N8LnZuKYhnhVrf0309tcq/r/VKw/dcw/RP4CFwTKtt46qtYB3dgRT/6Stpd8G
         HZ3+tmNfH14hFE4RzsKUOWYSc4pic3e5QxY5a83nSJ4umtEuGaGQP+IIrCBboG6f1YTv
         N7Bt3+0a/mne9se4J8K9seRb0lMUyLHr+/l4MnruSijt1Z2u9749D8J+R3bvSWm1WnL0
         8T4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017223; x=1797622023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
        b=mxnM09zqVezx3bg7E/QtGWBb+AI1MKDA7aLneFpLVv1f1pH0GcNQCfiFIbJPfv4JPj
         f2wkPwgk5cwX7HPWyUeuT7+439Rdih/HgWneXWl9cpBfrH33gZD2XN8jCKteND5mnLJz
         al6yv8UKczNuvBnYIJF3NwXTJPYV7c+rHUKDlvaVbOHj3NgNZrlhAigMQMrx4cNQk+IB
         Br//dqk9i1i3GIPaBFnLZz9rVC0n2hsEZtazUHsUXBNYce9m2fvorqgNZk1pebQsRUP9
         v020E4aNcvOJ8SgUVMXEx37gZs7cNJle30s+zwSRPXU9sZHpUuwm4UQUbEsHBUTgyeSr
         fjZg==
X-Forwarded-Encrypted: i=1; AL+hErHeBgjKULErK3PD9D/fVV/YmyZp0PpqOQqxH8oPCGTqR1tIA9QWstSZFn9Bm+5HL/2ZgoHxGz2j@vger.kernel.org
X-Gm-Message-State: APuU4Z/1Yh3kRBDymG97jgpizVHmfoDxvLW/OTXzzCfkfb/740KCvhfF
	iffbm2nN05YSuiohxVwO0/2ftOv6Db3TZJKxT/+CwB8R67nu0hF4wW2V
X-Gm-Gg: AZFdTZesxLyCjb80LnshHIeRCU3qlY3tuL7/71sFeejSsT4hV9j1ZJ0dItLiBeLzyUU
	COrqQ2xZ2wn3F+LA3NpOlCS77847qbkJVcVxcVhaOOWg51+XEZMGHzy4aJgudnB7TIR/yZCy3I3
	8JHOZSQ51jDYGOXf87WNguQECJbc4X2oPAace9G0RqSgPzTNnc43gZNjnNiEmH+U2nSfgPIAd91
	YkYyTi82YklvU7HHBu/8GQllQ5rzUhKXQLtSZ7HacAQI/rjhMSreCIPm2OAsuQtsr2O2yH+c8ev
	wa74MK8Rn6ZIExOyQ3h4EWjf4BIIj+KTZNoxXy90QfPvvoeSJ74edv4r8VsYfaMC4lIdAetR2+a
	0FILybJcSlTcjlxZyzcx1QjUgzOgF+GOYDPTeHrRK4mOaPWxjEd3WiP/0RUAy/QcEgTDhsSzeTF
	JY2bA+/DI7HQzar6ocpsywlhgymjrZPf2Mer5FwsXuff2445MT+4YdtzlQZZBS6vb0de8PDofzm
	UFIIx9uWkqwVzBPh/BgjSp0czEvxU8ozn1El45fxRKPCx9jz8g7dtyihe8wKETnBgVF2eGJO4tV
	RzizUttIV1DFK08X5jvw3GHDkghykTyh/+RSNIkyken+AKyznRRUZ7Vh/HLFQ3JEhrgW+TgwB5z
	/va7p60bLSn7sI2en7sJSPs33ehPxuAoJP2q1PYF/iBYxiTiGJx2N2rLK0yRrR8+TRGbc993NiZ
	tWIsdWS+yp+mq/SwazlFqup4ghBMA76CJXJNH5wTDxJfrrdaSIELUF
X-Received: by 2002:a05:600c:1e22:b0:4bc:1e57:f884 with SMTP id 5b1f17b1804b1-4bc27a05f2cmr74437565e9.8.1797017223099;
        Fri, 11 Dec 2026 11:27:03 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a836-1e01-5d72-a69b-091a-58de.310.pool.telefonica.de. [2a02:3100:a836:1e01:5d72:a69b:91a:58de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3661sm7653130f8f.20.2026.12.11.11.27.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 11:27:02 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Yuri Andriaccio <yurand2000@gmail.com>,
	Luca Abeni <luca.abeni@santannapisa.it>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v7 10/29] sched/deadline: Add dl_init_tg
Date: Fri, 11 Dec 2026 20:26:48 +0100
Message-Id: <20261211192648.62914-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261109163616.195264-11-yurand2000@gmail.com>
References: <20261109163616.195264-1-yurand2000@gmail.com> <20261109163616.195264-11-yurand2000@gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> +	update_rq_clock(rq);
> +	dl_server_stop(dl_se);
[...]
> +	dl_se->runtime = 0;
> +	dl_se->deadline = 0;
[...]
> +	if (is_active)
> +		dl_server_start(dl_se);

Rewriting an unchanged cpu.rt.max gives the group's servers a fresh
budget. tg_set_rt_bandwidth() calls dl_init_tg() on every write, and
__update_parent_runtime() calls it for the parent's servers too. For a
throttled server, dl_server_stop() cancels the replenishment timer.
dl_server_start() then replenishes at once, because the deadline is 0.

In an arm64 QEMU test (HZ=250, QEMU option -icount), C had
"2000 20000" and E "80000 100000" on CPU 0, and E's task slept 1 ms
every 50 ms. Rewriting C's unchanged value every 2 ms raised C from
10% to 86% of the CPU and cut E from 80% to 13%.

Alternating C's runtime between 2000 and 1900 did the same.
With P at "50000 100000" and its child Q at "10000 100000", rewriting
only Q raised P's own tasks from 40% to 59%.

In Juri's delegation example [1], the container could exceed the cap
on P this way, by rewriting P/crit.

Mathieu's "sched/deadline: Keep the debt of a task across a change of
parameters" [2] looks at the same problem for sched_setattr().

[1] https://lore.kernel.org/all/awfe_r5McCTzr84x@jlelli-thinkpadt14gen4.remote.csb/
[2] https://lore.kernel.org/all/cff3e8c36268d9ce47e4b1a4deaf0d8076965ec0.1795771148.git.mathieu.desnoyers@efficios.com/

Thanks,
Karl
