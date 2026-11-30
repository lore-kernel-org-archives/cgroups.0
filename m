Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010508;
	b=wsI8BZhCHUsG1NRQqaKGhyK3v6chVw5ZdOaBycLmPd/Az2v/JT4UjGtgTkF4lMl42sIe
	 NraewSTlz3WTtiq370SGS1oeMn0Pbs685hXBznno+PWr2t3g6vOtkC+CWvaibOR57cn5c
	 tYMBz7RBvQIKwV+sa1i3k3JsOEqJMvz+MvQEQ/X2ePoc+ZD/3aN9U5e31EjOqcTSP1MTr
	 oTgXscYhTctpyI3umsk/3HltSUoKAL4cwbs9L+5m4x6B3vyL6H329fBwF8PblnVn01DVS
	 gEh9waTFe9QXdk0J+qKqFZ3VY1c1F2nf3dQjpveSxB/oOrUQvH3lXUZKrfuKcmuRt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
	b=eA9vJMRaeOg9SiCt5qXT/aKt6q51PS6vz6QFlE2sNBd5xkkDcjeRvrlcXi45tx0i4VTD
	 gksXH2tfkhEGjwvUKmFegeW+P+phVffVHbFanHjOZLvQcsrJDZfIbIhUFv9JyPcwmdBti
	 9mXskvK0tgDZoiCqUq/69YPM1s/DdFLWdtZdJccIQVpi6fFkxZTfqIodYXjg4Y6Fh7Cxd
	 fOJR4kPyB5pOStKU9DcwbMv0r7jnEMcxtGsShosQg1YJJFOEwaTBrI0Y8ec5xdGJkhil8
	 Sb4B9CzfWlhB91GKpQ8kWOaIYmnD2fJo36PwKiSZbFexdW15Y1XlgzrRzeQEmZbVpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E6D606A6A8
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 03:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E6D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c58f18765so7546443d50.1
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 19:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010507; x=1796615307; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=hFnQZWSO2yMFR5GJB1/tR2c1P9G6ABfngedHwZ3M0kavH5TLLEFMtMBbLLo7tGXgnN
         Jp3AXnt4NO7cGBggOuF0XY2A3ktpcKqbqHVjxLlcdxnt7b4gqYC98S1eentMYxEAZVyl
         Y2t4ANXPIrlGYA3qmpG3ZxkOvIBXXX7llh1g0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010507; x=1796615307;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=WRIoPLTj/ZEa73yZKtgSVG97MfEFql8foFf9MBmosgiJO878AVHdj5fNVxQP7LLMWV
         O2xhTY65PjG2G8qco3mxZioiSIP6l0KNrfoqULv19OU7gI9yfFKIW81lwEeSIhawe2Ql
         g3WzHhcw/TW5vVjHG3y1m0LiwdNsIuMUMXMQPSuGkDXnf9WA6+ZR+2bX1w2qZu7/oG1K
         fEeEpJnmtnEselChEKhhK6/gulzAkcG/OtQLM7FsuiGq4h4jdg2TAn0yeChnf+9WsDy8
         KRuLU55KouJQOsNygJpeG0WHPgYkdaaC0p74VQArz5yQJAhJYG4vILegGM4M4x5jYHdu
         zjhA==
X-Forwarded-Encrypted: i=1; AL+hErFY9X6NKdLtcnp5I5g0OOF81UpTpaQvMU0MKoyxNvyAX8KLz2M5zlYIQg38c5OK9YLJ94aepqto@vger.kernel.org
X-Gm-Message-State: APuU4Z+XqsPZRBAeQnfrzOXeLZezx6MymjKtFgCD1gOm4eW67GeC/5De
	jM/OGDkvh/MDb1FtHEdO4BuaGANKRv/2H69xc/97t6bLkji8Ez9XNY3YO95wMwvutwQ=
X-Gm-Gg: AZFdTZcWRp37/+uBZj32yPFHfZlxxu2hgqG31ZGGt+oU8nsZHbZje5ObdS6zL0mqzRj
	0Pc7JJMK1YF/ByD0rBOVDpIU5mugHH86qMyvjiLesJd62iyjXKuIajnmlQJnhupJBthxO9lCBk6
	Lv/Rh5hnAHuSYqNmBWrYm8O+ACgBl8jYzJ2PNU4/P++AUj36rK7Uu2TEJJG3Y/2o4PjTLAfq9BP
	xBvOaGGdHmla6+cdTEefjaYT1mDQH4dzgGlXlUFKhmlmwEUEzz+qeClvXqBfhGlwNPO5BIOPIjZ
	HFUhT9cLofgNySBWnQ34Xc8tf9xvq0yBj5l7B0jZlVBUg0AKtFBA/59nSMAjn3OaJn/hECFLFNG
	Q/roN1/jgxDxTw527qFv5LrD174Lp1rqjHh8cOdpl5a751y15g0718RTgWtRSXt9ilCOeXcW4BV
	7gHGnXQ3nmwakynCi6oxVIEzR9TGJjLG9IjQ3KI3K9AItE1JIq+15ASq1jc7aAfgVsakNDsKZ1R
	rHdkWb5cfJ5BdLus/w4GLV8I3fAeBUKX7eAkj/ATilJEgbiXw4/WckT7ux/LoGhYdEairOUVBXa
	0QFtX7zIE1TeTT6lk8Fe8IUqUHF2DPWygG51LTFPPwpgxuORHtG7G75529iIHp4ntMczpkp4kcG
	mQKvj3DLLPSOU/uwSIiNSvC4bPqjCNgN95uyAkPUlfFnh5bvLqHy4xuLi/093XXbXfx1SGsSi5j
	paQYcZVOVBsKMPs5aQtLL+P7b9K2eQNyAqMCsQTCIe2cjSnSpHe14P/ecwaboQJ2ockl9NYjUL6
	j2ItUd8I1KKaVyAo/3ZcKw=
X-Received: by 2002:a05:690e:134e:b0:67c:f0d:82d0 with SMTP id 956f58d0204a3-67df42c46c4mr12019104d50.11.1796010507100;
        Sun, 29 Nov 2026 19:48:27 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm14535974d50.5.2026.11.29.19.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:25 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:23 -0800
Message-ID: <2cda204956868bd5e655b10feeddf473c0034be0.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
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
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with "..." followed by the end of the path in buf.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

(Also since we're here, let's make the comment BPF style to avoid the
wrath of Sashiko.)

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..0d9c93d68325 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -250,8 +250,10 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 		goto show_order;
 	}
 
-	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	/*
+	 * If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds "..." followed by as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

