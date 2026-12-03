Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261082;
	b=Il2/JULb3EusDvdykRmlrxvEUVAI/mPIE0lbNs0FdHZ870szO5LQewzRI3Wj1rXRTKR6
	 uX7FviiMkgqlPBLtbpteFPj0OfYuoc4Cw1Td/jR1Ztq9T5XCgr7+k3FNPw44pN25Yf49v
	 FtQfeTC0ZZqsqiuhD67UrdWfN8Y4elg1qzpXqqctDjgBntaK1WGu1Cf+0lFkpDJozGaoF
	 nCAUjn1rZh6GiFHjzejgeBpEPAWpZlGdNRo1Eh179Qg7/pkH1GgMt+LLT9nzNvlSt81tW
	 DBj4Oa149F55KD5WE5attuyPNB3gjbP76BusYXDtIh9d2LHwkGxwxPGSIqaCTSInNBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
	b=0FOeHZe+9HR589RVDoUnEXFvLhZlxsYO00cOjh32Wf7v3B6NMTdV1zgj9X3u/MommxW6
	 u8tATJ+PKCpD+aunWOHXskeofu2wirORdhbwpSUv2PPSnAJXPDj8aUYul0XbAXkSRg2tz
	 y3hqBNYzMfW4E7VGEKuY0XwXFhG6YoZPs+seQgMcHEFv5FBE+e6uYaVV1FAWaur59JTx1
	 vybdUC5+PBZyTwxIp2cx7SSVrDb2iPl16vMxUA24ErJWuF6Je2l7UDwu9xP4qhaT+KhD+
	 fTmR70s2i9LXeSw26S4DBPYt9L0gOC5VTZ6PLqK2NbhvxU+Sb4VgAhV4jCerDW+q9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9215F606A332
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 01:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9215F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9cDMDr6
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso79398985ad.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 17:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261081; x=1796865881; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=O9cDMDr64agV5hS0K3tXmAYyPHvogSSN2Xqsz/2oD4T0WPqGo9i3lARwYbWhmvw31s
         GUgS390k1oBM3VURY+aS2sOWC65rfru92x7BcKQYbmu68QqDvP57806DLh3HNjIgsFot
         JVFyn10BvFlpjJQZvTKuU4C9tPbfeZlZjS4NzaVBdC2jmQBhAcgu1ykJ6Du/at1epk28
         G4PIOBf89QSpyhV1JaY/FCKapd+lwqfmccMU6YlJm7qnQlJnoPESAPwSHJNDG5N6I/gS
         qQOGmzQJ+xs0HInnsX1dTjmCxOwn8v+7C0Rz+6UYcs+rS1Ur9jywHJZf57AMN1y/PBIK
         XxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261081; x=1796865881;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HSfSvLa//CfBVH0hhFHTxv3wB6wVs82gac0sHka624=;
        b=jcvasx4PTxkQ1F9VIBqkyJKF+OySJ0DFwcCeBN7saL/e7BbwKle+7+ewBg7a+r61kX
         L4QFU6KeDPw/Uul7hyU+fnPzxOtFRYrqkgdn8jPvhSPg0H10OLt+SQL0poKtQI/MVbfK
         3FDXeU/X6iBaAryvNFcHwoAIAtbDchOAcHt4ICrKgxli98fzvYdxDtG8ugWWe1bRzsnx
         V6SCT01iamKHK3iS/W7haFY2FxMkGp8mhn5RBnCg1PeYVuCOiyFKJRdNAotc1cICB44d
         04hVICbXUqx90LH9TO1Ecfmz0PwbJlr98P10JxuWpw8alMlaU/ZTrdWE9u8EtdNVQRVU
         E5Ag==
X-Forwarded-Encrypted: i=1; AL+hErFnxG8vcppjZAcXV+yMdrDj8bdu6omfr73XuzDzd4e+RAyiruc1PCRyM5NMfPChgd+1m0yTCpuG@vger.kernel.org
X-Gm-Message-State: APuU4Z/5BjchI/h7rsNWhbq5zS9YLGDZUhESZAXto03lbF+TBWNIGWEA
	FRAUYZL/aZccVz+vOYmpGzTEBUiZFsusPIgO1oZduuFxM1gpglI7T1Ti
X-Gm-Gg: AZFdTZfPdFbG+VnufALO226KwV3ujle2NwcCk4FcIe0y5dFc9xOnH3Mynbom7Sj2t/m
	60JrOgr5EANWedSfGxgpYP4YvEv0Fh8S4QBVpW+0bVz9H1uMOkrn1gdEN2b/s+qCIpnYWBc0R7Z
	myrOXpH6wZTh1YlVmUAeglSRhFpbTfH/NmIT6mBxByF8lUhT2V8P5OXfEjEoEvEKRyqCbMjwOTv
	eoysb74eKezwZv0Dz6Y8NhNQdtFg6ibq/gGa3MxqWU8NB4nQQYEIDu4AC3MRZxiQaiKB3T4EVtF
	8qV+Ck2M+oImusDDducFTyapYuupj1FFKHhb3o2rUHQ70nfgeL6vrjsiKF3KLItmg3GAGU372D1
	lXwkrIIwKUMhdFpqzsc0P1WxfDZVPCUBANUUUx2gLt1x75LX1U6O9ZWg3pDUUVZnwcUEXthap4c
	khWkVr8GfUXmuSjiITXyv5cA034368ZZMDNRiJ2pz7qv2SAN3EqLlhGx7Sw/Ii0MV2Xdmb+boZS
	A2dtjFrFkwfwQViU50Zw+FMxlDG1KwERY0zBsdn0/V8IYbtNVixH3+D7oj5cjFxJ9bUnVtsjjUe
	GyBrnwOb9KyOBKEaUvq8YDGqdAUFC/nqQ8LXiyjIzpL1NN/wldlfVEf53iZn3m2Dpl7Lr4o8Vf5
	2k2AojYo8YdhESHE0kXeUzyk4rDi3Pf2JGQ==
X-Received: by 2002:a17:903:2307:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f190127b52mr14859775ad.7.1796261080588;
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f18c0cc955sm9152925ad.29.2026.12.02.17.24.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:24:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:24:39 +0000
Message-Id: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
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
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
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

On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.

In v3 we agreed on a production ready policy that users can enable
without clang and kernel sources. Roman agreed in for v4:
https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
but this v4 still doesn't have it.

On bpf infra side we added support for struct-ops in lskel.
So there are no blockers to have builtin bpf_oom policy in vmlinux binary
that just works out of the box.
The user should be able to load a different one, of course. Ideally signed bpf.

pw-bot: cr
