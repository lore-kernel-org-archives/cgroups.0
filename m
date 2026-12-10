Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882967;
	b=wmldZZ+FttBdg07livevHguj7bPjfOxQspCwl5X1bK8fFqK7Ari3OjLgUxMqe8z8DFcU
	 yJ53sojk4yXq4g2MsQxVEleGDADXTsbQHjUQ3R+keG4qMUS1Y3/TCBK6f0cD/drI82ZIH
	 +iLRM6RCz9tlBMF+lzbPQxE0bsy1T2YQO7HXPPoJhHo15LGDni9eCtPCVP0A+iy2wnk4L
	 4z/7pl5cQZcRFP10RrYpCPJ+7mLBSn4hRPJu1XGTyOgOFJ//n+Tb0dGFwjXIhrZjuhptC
	 5RcX+2LQzWe9tImxkad2aX1mKTjEdnpxEu6mEXJOEv4xx+HRLyW/s1L0RNpMgM4HJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
	b=JAtkC7EewFp+WOrgGPnMpKrRDVWS9KBQqW2l13h9MwCJBQ9oUUhxndcaUx8TfwZLAG5O
	 zMfrfDSQy7wkWtYV9XfKZMexc0O9LlOIXvVzG4e2+QwiYCkk8beHtCfYcJKfz1bxgVd4z
	 zMZYhVBlpKm48FM45233ML38x6MEEK+IFUuH534mLrZgcdUCibDsh94LPRYspM8PDA/Ni
	 kZySyt3f0ikm3ehhiMhH6vaVf3k/oLGt1NPsLM/RVzSVtlV41XWaY3N9RHSJ9YZ9+oTP1
	 vpYFVFgpIm9jPtwfpcBJeoNiYadlBABznV3VXlrcc6eNY/qgIO4GA9Si1TOHg6VrPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC63606A323
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC63606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M8RoeNUn
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1662739d50.3
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796882966; x=1797487766; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=M8RoeNUnAQSxWlnXHofu1zfwsaERZHbzSXSFEOEiydCh3WxI8ORI1Bwim74y5pFKOI
         Lc2TQPruihCSA0veA3DRdpKO3ndZkT6UZq4k9ivhaHSQ9HWaD/SpIpq3vP/+FYZiwFzt
         P3BUvpQ42slPglUbU4aLKsrE6/o+yVPiqnlAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882966; x=1797487766;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=qx55o4y1nHFqGxjyQM15UkrTI1zD/ea5daKbg8Bfjyl5LGULMYXSfCgtUwwzwDPNMv
         /+atJw/X696wrHb1JQNcrYKLL641IJh2trXi3OMPB+DNjizbgQjdeBBrmY6Xia7SzFUq
         P7qTkM/QRPYmMWvjQWGHJFD0Li/G6NGcVRyrattQla/opfdsyw9k2Z5lsgOpL5PzOPpA
         SojXl50xw7gqJnCJybI86jzH0Hjvkz1vUA9iCqjRvNNIzojL6PNjDoJn3WHjwXVa37c+
         Qyk+ir9VjgTrG+H7oIrKTfDAahe0Af1CY39t4JQ60VMYRDpSfXUoZr+CebQI2RBeGyTk
         lZ0g==
X-Forwarded-Encrypted: i=1; AL+hErGciTZ1N9vVkhC7bE5Hq6opJreizjeLCJTTwbkA5lZTO2XNt3bATStpMT0R6/ntI9xLob3pM4+t@vger.kernel.org
X-Gm-Message-State: APuU4Z+oug11dObRASTKF77JmvHHM0QxDQ6T2zT82y4AbG+VlYpdzr8d
	uHQmwLXMI7zErh28NiVobPLyf25IvWputA8w/jAnu1SdNtChxluWe6b1y5nHGbANlj8=
X-Gm-Gg: AZFdTZfGeta68Kogo3XHWv9q65246OTUyStu1PnqVyyjvRw7s1RGfwb5olcehJUMhlX
	P3U8plpxI+Swu4AGIqcj8fpt8SwUe7gBaHyKoCDiXQGcNMutanGdY3fMAn7+UozPs9Vped/OPZK
	gacKx+OpA3Lz3xZp9uZ9u5cIphhlLWOtGQHlwNUXbmImGyDPPsHggljUqQD6K/zqrxjc84hOK/Y
	Kj3AL4kLzO+QifXavc+/JT01xnB/ep2BIgQRJVfR0RlElgMsvCxEWj+SW9gLHp25hTYdSLx6bCe
	ZxlEs9wM4fPvlH/abUo4eKlW8vRsbjlYCRR+Kg4m8JcYxwTCIDzy1q8mQglR682X8Tm7LopoRFm
	4qN23Jds1B1xfr2IffgJsoBY0T+9fN5QE5UjuOfSp3guJKtLRaZKIFjG4GNPzvi9KOU0XFwLnit
	NFAqdgfy2WFpxbIAVfPP38KtbDy3xkF5AcW10PJxI6yRnJI+2hrA/7mAK/rP8kSfS7iYbtUBCdG
	YmJC4KunI31ogzD7cjdthPDZZtIcie1APR/ZOrhRrzO7nGr8My1NjRd9sQsNyRtMzbtnEnPxhrC
	5aR/DfjmQsbS4FLyFAwv0seeG/Ma6glwgs2O3Ex2Sxs3/YztSkPGrpyZvp+QQ80QjPHKjKxI4wy
	o8zPymXXY4+8HSE59bxdoEU6YPtQhIM1ZVWGxPr0GZlEEoXe2gcahohq2/YHgygvBZFdhyKclW3
	dLk4zTy7JMr1eUNOEuA08MzEchkRlfEk0UBq7E4EKspBxZx3g+vVx1zxVLN9KqSM7aw/glLeJ8U
	SvBOcTLZhnWeXNnZMDM
X-Received: by 2002:a05:690e:140f:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-6802d971a54mr1975403d50.5.1796882966141;
        Wed, 09 Dec 2026 22:09:26 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2434617d50.4.2026.12.09.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:24 -0800 (PST)
Date: Thu, 10 Dec 2026 01:09:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>,
 JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Josh Don <joshdon@google.com>,
 Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
 Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>,
 Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
In-Reply-To: <20261209183232.2129429-10-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
Message-ID: <axpCEDE0qg3Q4EhS@chrisdown.name>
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

Hi Ben,

I thought I'd chip in from systemd(-oomd) side. Given the title I get the
impression there's an attempt to instil some amount of similarity, so I
thought I'd have a brief look through and go over a few things I saw that
are a little different :-)

Ben Gardon writes:
>+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
>+{
>+	__u64 *last = bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
>+	__u64 delta = pgscan;

This is a little different than how systemd-oomd does things. In oomd we
rank by reclaim over about ~the last second. Here the window is since the
last relevant OOM. So that has an interesting effect I would imagine, that
an idle cgroup with old reclaim history is much more likely to get killed
first.

I suspect you want instead to have the policy have its own periodic sample,
eg. from a bpf_timer.

>+ * Terminate an eligible task in the chosen cgroup. When memory.oom.group is
>+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
>+ * recursive group termination to the kernel OOM handler; otherwise it
>+ * terminates an eligible task in the chosen leaf cgroup, retrying up to

Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=kill.

>+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs can be
>+ *   supplied through oomd_policies, keyed by cgroup id;

I suspect like systemd-oomd you will want to only honour these on
root-owned cgroups, or users can omit their own delegated subtrees.
