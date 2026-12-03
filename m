Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260779;
	b=zfv9rPhsgVOq5vgdD6ZsdntzJeHpFzMMk5h+dXZ2z/BZnp8afvZ2yUgHeDQrluPs1Mor
	 Ot5SLB1dbBfgwxGq/Mid57Mgxca1Lw32tQI6SV2dulCwhygxwXN2tw0kIVnVvsvD2Bmt9
	 nxtPMQ81jnYMa/pAMLhgsbIfIdV2oPh1cbXyg0IXwX+2wW6YKNbxH48pjcsRMiVXCOVmb
	 ao7Pa2DY5xVnF/3Yi9QkEyNwu7UP/Cz2Iy/hOnkd8PwX+xqWSOhs+S7EFHJFGJySZ4duF
	 4gXXVf+C1xNLaL5h1eOo181bqq+My8xDoUVZ/1ffiAjolD/XJ2feGaL/inarNugagBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
	b=gXFWNPF12mtr2OqJcsP1NT2FYDPYQjJL6WdGy6ErLaIdPqHfnEOzGWLmX0cxHqB3Qvic
	 0E0GE1s36rSzwtUp48F5cGS8TD1W5BkkjrXzd/1XcsosrVWmetqWKIdXC8IpFU8cPYRlT
	 nDisbej2rtyZpMRMVh66an3go1elca9abTWQnFKoIHABZk8KMnPIdKJ4y6odEXjPWTjCo
	 B3sxrD5gUsYY13LgAgqErhQMrI7SUD5fU7aXu2HCL9maCXGUnWuiTD96/Hj97sR1yd/ry
	 ha4cdhiQvRTcediwSWATO2HzqR/HYnO/G5XDB72m/0eUzixICcVoQrkIZplKMRsdFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CBB606A322
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 01:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413997581so9349079a91.2
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 17:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260778; x=1796865578; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=QxOgrZg9wYayWQnBXzxwwIPqdo1y3fu4edUzkXjNML9nVJbGIv6SZLCR1Wz9prp1bN
         DSe13fETC3Lf6O09h7DIX+v4zb4Pp6ryd5wBRU8upkhQ/zYl23p8fDC3EVRATImzP1qq
         z/t+9oM8Chducbt+KAVf+8lA/ur1EoAAIt0yjF5Hr6kxDpJ6wXEXrPjNEVaJaVAgPmyY
         V0/9weQicCbVbNlPGzmrOqBEk8QTurUBiQ1g2XzP+mWJ8Sdy5rfxSUYLkJc7Al9wiBmA
         eId8mK28pdpiAgHpXm/mj3KQRJGowYoHFn6V3TJvx2XOi+bYrU7HF1UrGms6CzcD4uu6
         GoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260778; x=1796865578;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=shluoLTrU/s4Qmm0RbS04IrINjMaLlSnKzZZO+eTBltapXIk/Q5ecQ97C4zUUpyJn+
         /o53r/Fw1+qwyrV65lOEZqq70S24vSmjWULqFmm+FTpOZdzVddXn8YffklN35S6aOa+a
         eQZPoqYVkum96PFP1tRS+ETZxEQkj463rPbOmxM1OevDRYHYN3daZ0QnpFdVme3ETmv8
         jtLTNikH96GhZifmMp2xnlV2/xqsPFB4fLpkFGfWp3itSZ3+86jBXR4+1DQKKWcrH2XD
         nKIymfACqX1aHixtfzurNEoZTqjLmVLIGZeVTL1tPUuZVSixufYXVOIUpN9+v68BBM9X
         LLJw==
X-Forwarded-Encrypted: i=1; AL+hErH/3tQ4aPttu7vBmkYc2wWUFAT8miIlzRt5zV1wlC8Ye3gxtYJFiIErJwwaYKBsFgekxuf88nP/@vger.kernel.org
X-Gm-Message-State: APuU4Z9RBgRswsKhWXBeGXfEMAeVPsf+yGjtT2vkfyt+3gwfq1vdRcpo
	O5N+3WngD0f9dBgyMxKbsw+aajbgmTbF0INi68Ov6ns3PZ3feGdze9QF
X-Gm-Gg: AZFdTZcK88cK3UP/laXE6zH4EjF/rTiWHFnvpT9wuukh/k0tjeyMafSgyGTc7iAxYOX
	w6idMF2AZR11qS1oXavVeznmK5w58HgUeLEf5KDwzp22RVPZJasLbGZFea9aVlpl3T3v375HI0f
	EL/XO6Oj/t95DxgENACJ4qMhWtH5Lb576CSeMlMdoYb/gsmQoXOmKYWh37MGAhbLbh1sf0zGoBV
	sW5TFljvaF9lLl9kMFEic372zAODcMRrb10LjWWM0tr5WLyQd7Y0Qdh/s3wgNThXLbohlkIFOta
	XBqF+/M1K/uJF7Yd7WWTHJnSq53e2NRN6oB33Q0SiprTAKzpmc+EwiZF76NcIBD/+9xpXMDrFgx
	Tm1n1yqOInJz7m6SGRT1zFOYbL65+4jkjBjk6ANdwQbY5vUAO3BfAvI0K2TADdy69KvECcgABbu
	znencEHETxbJtDbZhhnwYeWn1gcWomnDEAhUhbYeC8oETjtc6KDQc9lZRChTy3NxxpUaNjU8E/w
	kBNR2vpTtYg72YNxPMFSEukobJaUwBD0orrTfYE/mnLqTxGAhNwp0u0G/37BAhjMrqEYcvOHlg1
	ynVQ9KTQyLgs2X8nkrPnUnGNyZblbJCAvLOD0f1wXXISnj07LQfIwu6NBwKbUvLUNr/uwk3xTdP
	qxx8snMCXYr762yAxF7yJsxYnkLSgW8fC4g==
X-Received: by 2002:a17:90b:2651:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b5b5f35611mr2593183a91.16.1796260778186;
        Wed, 02 Dec 2026 17:19:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm1612144a91.7.2026.12.02.17.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:19:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:19:37 +0000
Message-Id: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce
 bpf_oom_proactive_kill() for proactive OOM prevention
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-13-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> It cannot directly terminate a specific task chosen by a proactive
> userspace/BPF policy.

It can with patches 2-4:

  proactive prog            bpf_oom_ops handler
  store pid in a map
  bpf_out_of_memory(memcg)
                            oc->bpf_declared is set
                            bpf_task_from_pid(pid)
                            bpf_oom_kill_process(oc, task, msg)
                            return 1
Drop this patch ?
