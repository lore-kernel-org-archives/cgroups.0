Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484688;
	b=wgmsQ5RGYGJh2AUG8b9afvThXeIv+FE8zFAsQlslFKTHDvk6nr650RcZQtSdrCYHNqvg
	 xgpeFv9cC7TyJDjtS5T7ukCKsLBtPj5auHPhDotGH4sHy1JJDuFeLV+rsFiU6XQfr1J2R
	 lFx4gxmWTCswnoMFt/n+cTNrO2VCaXhrqp4RTv2TS9brBsvHkDX+QFmoQN1FrL4JdeMkv
	 qOzwrlvoVGYoBOtTGEaUtYLoVMOs0LNlbnQnhGVFtBywft/hfoct36ASJuf8oOr80k4Sl
	 Ey0xTVY9prHi+4yeeuMi5UdztOTwc/MHJgCZtI4MDzKCbKNwurUYTy+pI82BplUTU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484688;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLhnrxydd7FfgTxhwVKg/TeNPAckszlGDm7HEWMH/cw=;
	b=uvRMTbS75SUX++ULxvwXNUT4/A1EEAGSsXGF1V87H79OzLgHRoZLHihD6RXcwvVZSb1M
	 k3uDeWfH3OT4T3eLdtFyzQOBYb9LBTgXfwxS5r6KbBjMIxRV9+dJJAfDcxkQ7XvuQwd3/
	 vPFDlVBSlencaCJdgcxRT4Bspi2DBuAFpZAgPe1RMdD9NOwksUfqBjOUWwSfFBfSeYDZ4
	 ZbtPlcw4HcEIr3CkaeuawncRQd6+iiCCwOlQVAnZB81a8EqMbaQZxB4KWLLhOWHJ2X42e
	 E4R2xelaC8Lr+euOI3oMBzgqmMicdz1FJG1uPQorBUaXxvutH4m12KQRqvaFAuHrsmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DjtsLEcq;
	arc=none smtp.remote-ip=91.218.175.21
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D727606A32F
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 15:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D727606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DjtsLEcq
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sLhnrxydd7FfgTxhwVKg/TeNPAckszlGDm7HEWMH/cw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796484686; v=1; x=1797089486;
 b=DjtsLEcqtftGb3rguQ6j4KcjcruAdMnhxYp4bLMEPUyPH15cn5FEgVHxPxNgPsITUadtzKHK
 2ibbH72ju97m5NqZffRDmWEFPokTL9dzLR/28ivDdn4wm8ODjbiAlRYR+HYd1mEEKH1rQPYBjdB
 cruBm4brP8J0oOfC4dm3NsmM=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id efd073cd7e9ffcb6;
	Sat, 05 Dec 2026 15:31:26 +0000
X-Mizu-Trace-ID: efd073cd7e9ffcb6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Skip cgroup attach IPIs while perf_sched_events is disabled
Date: Sat,  5 Dec 2026 10:31:17 -0500
Message-ID: <20261205153117.3127363-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-feat-perf-cgroup-attach-ipi-v1-1-a0e6d3cce8d1@linux.dev>
References: <20261121-feat-perf-cgroup-attach-ipi-v1-1-a0e6d3cce8d1@linux.dev>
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

Hi Peter, Namhyung,

Gentle ping on this one. It still applies to tip/perf/core
(f038e449d984). Any comments?

Thanks,
Qiliang
