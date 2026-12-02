Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245471;
	b=QgD5ZxniXGWbjUbgS4hy8NDTamDcX2+BLTRBXjreKiNYxyp7aXwC1khLX2AK4j63OZdZ
	 7DvGNB5/v8nFx5dIg+Zt+wPCfPRpw3NvCzjKI3c7Ga3+zBIIrp+4iTl3JpNrom6CWUtiu
	 HJKYSSLDd/FyikwWFWgz7m6jQriAlRI4JnAdvADoCPLUdpVOrRyR/MXlBod7VRNdrwi5g
	 3UFH9s5SVboPRYNoXzuvGyBkHK2UhzPkfgREOalW6iuvMBgRfn/vXdf6kSAeyWYO2dW3T
	 wF4SfkU0bpwZkzJKFz93MX/3FJRMqu6DETMfghl7D8pjhzdAhzTmbwFdnJ35SQ5Wy0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
	b=tDCk+eaOZF9RQMoePyWe2UgNnWuilsR3nm28wXiZakhUXsQ/LI6LaDnDs7gvKFDEV/Dd
	 lmH1sjcp28IUUhfyl4X9qNqRXavZ4+gzpKvQlzUjQgzVqQqtw3bim8fT9JwG98HM2Vz8A
	 g88UEIJXGDS9OzmW+imc/TxOANurCotIveTbdxrzPKkX975lJGSelymp48XpRdE1TEGx6
	 eBea93NliWGHPgs08YPEdWrW0j7e6ez4WFANe+oOprFO2LgNGXBb72xw1GpR3WgQAb/gl
	 Np4nDDSn17IQGW3gh50R9h9gV9qEZqoEsxTfB9/xp/hhkSZHRsMLz0K2CVLK8Ujj4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MBmSsxfF;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D5D606A6A8
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D5D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MBmSsxfF
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso17723924b6e.0
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=MBmSsxfFpwbm2aiO84xDMNlwi49lsrX0M34Mjll1TFECpB4FmSWOfWUpcZMAAsHjBS
         QEcKLmPbKkEx5VhyRhumSOEMknl32647iFEfZ0wXBD3D+Ll0oO8Rr36+rAUw8BuRuZXb
         8k6N8wJFDPL6zXDSTh9ciFIGX2JGEwTJ0Oj4lH0so+H3j2Zl85EiWBbiDbCsyNG1lm2/
         E250OLqOSyQgsB+fshiRFnbcrbajzOQATFC3GGjd0CKmH8avwE2wQMcorGWDrib9lF2r
         uFFXhYwuXYR12qnVJSqhzVHRcRKFCPYKM8iy/qPmKzkSTEFZgM6kVwBQYL+lZO1mckvA
         lrww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=eEdT8+TccsdgqtfGJZhSJVMPpjqUnxyVwjGG1qvg5whrHaIyvupGvY0tD+fbhx4xs6
         RDGeLUEDtOdtaZ6vXAFaXXtzBwOLK6Ru3BhBkhj7zwLlRT21EyrzC8TYr4azJoKslDg6
         hb9PvayYyZ46ByRhJBO9XrpJZh8NWNeRZ5XkkVMIH2cXKtCWPMp/ipgv22KvXpyEH4EZ
         yuBNRg8wJFrmeJeEB2wZ11dPXvyNjFZdBPJk0APDTZ4qI58XTX3QcdfRLZUtaynErva0
         M7MxWnwnZ/f4chvPQn4cmCdwDsVFrtbqkQ6Ox7+U9Lo3B3zC0FVguLmM5w6tjM+HN0Zm
         l6NA==
X-Forwarded-Encrypted: i=1; AL+hErHYbHQrLf8UnnWsgtu6H8b54tJEfr1mIiEVX5XMg0QrWoP2OePu8VVcMPfNs/PaiVKdW1mTAwtP@vger.kernel.org
X-Gm-Message-State: APuU4Z863Px+xRpdtPDWXD/GGQs0eIz6bPvKqizLGHnAAkTFh2egk6Nz
	lSvH72ZaQnoEjvb01qrabQVbgdOFQkbfllTnsgr3Yv4cO0QbRSoMiI5R6Hlx8aTJoWm54fDkeuM
	YzDFCzAG9zQ==
X-Received: from jahl18-n2.prod.google.com ([2002:a05:6638:8c12:20b0:619:b583:7fd])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50a1:b0:55b:f8cc:aef1
 with SMTP id 5614622812f47-57a0a930345mr41085290b6e.15.1796245469513; Wed, 02
 Dec 2026 13:04:29 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:56 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-7-bgardon@google.com>
Subject: [PATCH bpf-next v4 06/17] sched/psi: add a tracepoint to psi_avgs_work()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, 
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
monitor memory pressure.

Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Switched from TRACE_EVENT() to bare DECLARE_TRACE() (psi_avgs_work_tp)
  so no pointer-only tracefs event ABI is exported.
- Added include/trace/events/psi.h to the PSI entry in MAINTAINERS.

v3: https://lore.kernel.org/all/20260127024421.494929-14-roman.gushchin@linux.dev/

 MAINTAINERS                |  1 +
 include/trace/events/psi.h | 19 +++++++++++++++++++
 kernel/sched/psi.c         |  6 ++++++
 3 files changed, 26 insertions(+)
 create mode 100644 include/trace/events/psi.h

diff --git a/MAINTAINERS b/MAINTAINERS
index d4ef52c5594b..8bb61211b7f0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22397,6 +22397,7 @@ M:	Suren Baghdasaryan <surenb@google.com>
 R:	Peter Zijlstra <peterz@infradead.org>
 S:	Maintained
 F:	include/linux/psi*
+F:	include/trace/events/psi.h
 F:	kernel/sched/psi.c
 
 PROPELLER BUILD
diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
new file mode 100644
index 000000000000..838dc95c3401
--- /dev/null
+++ b/include/trace/events/psi.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM psi
+
+#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_PSI_H
+
+#include <linux/tracepoint.h>
+
+struct psi_group;
+
+DECLARE_TRACE(psi_avgs_work,
+	TP_PROTO(struct psi_group *group),
+	TP_ARGS(group));
+
+#endif /* _TRACE_PSI_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..d89c40902492 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -141,6 +141,10 @@
 #include <linux/psi.h>
 #include "sched.h"
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/psi.h>
+#undef CREATE_TRACE_POINTS
+
 static int psi_bug __read_mostly;
 
 DEFINE_STATIC_KEY_FALSE(psi_disabled);
@@ -607,6 +611,8 @@ static void psi_avgs_work(struct work_struct *work)
 				group->avg_next_update - now) + 1);
 	}
 
+	trace_psi_avgs_work_tp(group);
+
 	mutex_unlock(&group->avgs_lock);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

