Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662490;
	b=5fy00VTcyBhlRiONiJvPiCQ2FRxH+vf/l4fmfsCefmFUrGr6HGy/JEzM0TsDa3REzid0
	 G+8vcjX7xqodAe9wWGrPUrIJkytEcqQMvQ/rXNe2AvwU47HrO38R2+sUZoARLrhdayHS0
	 jC2a+rIhyjLZ9SWHm0JNEwMXfcSUWoCa7UAv2CrDVASQZL+pAowiTXcGFonj8tsCNC4PN
	 w8mR+UPqAyXxJJtfuzOpl8KwLMfgRfh8f4jHkp49XFVdT6j6RlLmdbO0D97DX9MUD9DLA
	 SzX3T/0UDbM0//BqR3uLSH4QG5peIglre5M5V75LC5vhDE5guGaan9xDZ4xz1IEq+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
	b=eoDUE4ICpkSMM02mn3KLL6GDQiQv+IN3+SwB0YinPoaKJ84ng7jSmAUi0iI4JEvOE6Xl
	 ZGjjyQCXgh6PPcguDfdcsIVwt3aaC0CzZXujgqjgTaeowPNYInYam5wMXtmsYccZPZdnH
	 tCsAlz2mFyCx9yNOCocTuQlV9vuPWP8D0hj44tAoNLXX5T8t0soQr0QT5RBUhZ4d4G6xh
	 1VRshOY2K75g5Cajpfid9hgBsgc6bxX19xC77USfM/cg5llI/TMMLUvIDiMf26L/VegQC
	 Y1dTsJn83QKMxw9dlSJraqjXyeFGFvSN/W18PaIwzBJwu0UW/EP7a5ojNu8FD+IEf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHY65QWU;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E9F606A334
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 06:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E9F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHY65QWU
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f037541aefso934896e0c.1
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 22:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662489; x=1798267289; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=sHY65QWUXRHM6rCigv0LNU2feXZ2M1Y8z91j16Sv/AdVGmc2CUDRy9kwMfluBpOag5
         ypGLWMnwB7TBlMPNMIXSMKxjp8Z+qil0B/LbLa7/41pG1e3bvgeui8fYpT4RLsgGEFWU
         EzezaQU0M2r6w2IrvRBGNks8Z12f73WbL40ydoC/upA+Sj7szGxPo2KgeqlmmcgTSuis
         bHuXk+OROel7zfMNI9pHpPqGYpDlLo8pcYkCL03KqVgignyzBXgU4exOGmcO0UrSDodw
         4QQzIFT/nTU/Q7ZF6LZqoFkA27+OGhM8td31VQ8fCZ1wBuuDX5zcNHz3KSEkcClt47cG
         STmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662489; x=1798267289;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=yAOIRuIqeYVIxp1bxOj0RoXYij/dlSGiseqjLpmeUCga7kHE+6XKVUabzfhrfBoCsn
         slyf3Be4qUNs4f+hqRLj46DuL0gunGHrxDCu1qamN7zVy9I9X3VG4mEvexwaPFL7Btxe
         UL+lKwzZRA6buxt/VgahK4QpVVihNi/qFjk6IqI9cZpD04trxEvVaP3w4Fhzqp/FWi/Z
         6+EWdjwa8XJfeHiod3jitTDVSFATSMyEbGeEGB7C119Ro06OoRG7qxXwih51s/HmjxIg
         UcbP9nsE9TdRg3W82XCCZi8ZFrb1AVCieyGBORpBLaNPmveKs2NvSuvxHz7sijST6SGf
         DJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErHo7mTqc+Q2ACoR5aG2bJKUaFR+u764aysmMLBqqPTPUyZBFloVItx7Evyt4nhn6RT4HHhcHSbJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFgf0QxBAhvo7EpZjqgp+tyJL/i5u+c5NZ4hJF4HHe5PD4z0Dr0
	1QuxVt9ctq5oLyLIiWX0ZDcts401L6wKiq3NftMxj3HxmHI/KjEc3BuA
X-Gm-Gg: AZFdTZfxbLhjDxGzHhiPh/7QWrRFC9q6XzD0k1iuvSaTRyRoV1wGuZIhd5RiBm1ftPF
	FiGl6WrlEqq6jTAu6XFR7SPmXb5mxVnV06Z/xmfVQ3R8uvszMFgpDhnP9J5bg82GOhwNtudfShK
	DsNwZnBJVeUbtuz6+12YOCHTCeQ1ItJmyK6pXBSxBK90WWj+DqSykj095QGTpVdBj01vBJATDRy
	1j6/x/UeNmuU7PKQtj68TDg7XaTC9PKyEGNAbjQLJGeEIcAi4yKSTkce33zdJyxs3vY8ezqYmSP
	Pf2Gcn8UR95vRgmh+UhTcZxloVD8MeLv2K70y/WOCmfmf6u/Pjcr/zdJnbhsMQdi7wAZ5+Hv6rk
	VnTC7vSiV3JmvXi0stGNuizACIYqUhGkTK65MNw27ooTSPUkxAZPngm5NCu54Jy+lCVxWQ2Vsdp
	T0pXPtDbCvT7EPtihUBNHHz/IKjeeeBJIOeA/tSPBp2hggYRfo0aVnW/VywsACMJOZpFSuCijWi
	zNs89VP9aOeUZL3cmWrFTMm9GFiLFO7ULPqriGidel3Sc+nD7hwFIaTMky9kRITLsotaPBdUCzK
	h2H6pnIeKFVRtp+M+k5RkMiiJKua6N+zdr4Lv36Lrhy8R6mkDpYVDzze0NKsZ5K1cNvivSb39RD
	o6x5WBdBSbch3D+wHS+Ta7WmVJ7S1PfVo1L1jp117el/1n5ix5M54beQNdpVI3UV4c/pYccpAG2
	mk
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr256580e0c.5.1797662488928;
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm229083e0c.6.2026.12.18.22.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:41:26 -0800
Message-Id: <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hui Zhu" <hui.zhu@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Shuah Khan" <shuah@kernel.org>, <davem@davemloft.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "KP Singh" <kpsingh@kernel.org>, "Tao Chen"
 <chen.dylane@linux.dev>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Leon
 Hwang" <leon.hwang@linux.dev>, "Anton Protopopov"
 <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>,
 "Rong Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Nathan Chancellor" <nathan@kernel.org>, "Kees Cook" <kees@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>,
 <mkoutny@suse.com>, "Jan Hendrik Farr" <kernel@jfarr.cc>, "Christian
 Brauner" <brauner@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Brian Gerst" <brgerst@gmail.com>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon"
 <paul.chaignon@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry Song"
 <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>,
 <cgroups@vger.kernel.org>, <linux-mm@kvack.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <cover.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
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

On Thu, Dec 17, 2026 at 02:55 PM Hui Zhu <hui.zhu@linux.dev> wrote:
> arm that claims something userspace cannot do.  The workload places a
> victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
> (112M of file cache rewritten continuously) and a one-shot 64M anon burst
> C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
> pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel

No. This workload doesn't need bpf or an agent. One write is enough:

  echo max > T/A/memory.low

Then reclaim skips A as long as B has pages to reclaim:

  shrink_node_memcgs(T)
    mem_cgroup_calculate_protection(T, A)   elow = max
    mem_cgroup_below_low(T, A)              elow >= usage, skip A

The prog gets the same skip, but only after A loses pages.
That wait can help only B and C. The cover shows no gain for them.

Tejun asked for a realistic case that user space can't handle:
https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
Pls don't respin without a workload where the prog beats a static
memory.low.

> Patches 1-3 are Shakeel Butt's base [3], included so the series stands
> alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.

Shakeel's newer RFC removes the call that high_policy() defers:
https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/
Then patch 2 has nothing to hook.

pw-bot: cr
