Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021681;
	b=q0LNcyt/+CCAVbfzZmDnLcqwRVn/L/m6SrhNIWZCnOxmhmbr2CmcWj3T/ofMsi/3Ni5G
	 TfY+Buy1Xl/uxU4Vc41ICqVG51COCS9+rcqtNN6givHS8n2wjrIV/BGWwyrj3BtJS5U3U
	 hB6uhGdalbjjMwgvRMj/PzHLGXOM6/vkQjEtCa/lgUxJbbzBnoHANArgElL++0x9zFHWC
	 Twi0BNuZ2OX6iLDpvb/WDF/TEY1XwyUGRdhFzBPCE8EKc4UCkvNj2SIjDIiWjZPb8Q2Tc
	 vxNcaf9kJhVEDvmHITGZf2l1o6a1WcOgRYrFjefwY3DqCKcJtra/+BoNISLd0OyUJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
	b=H16YbMdu8yFIxSUl4GBUox85xB4N5Eof75rSt9LMYf5rMs/pZ4PkDtlpV5c21JoXwTH+
	 GY62GMgIAlbkhk/8ZRASTGHvzxDUuiVwl0dPKmykDvsjY4y65+xSyCmzCnVsmUvZ/Q3pA
	 +OciRe0GOMFmc66LO7q0dJ7dLkWb99W30ilvurGROOyvt2V69x0l6Vec19dsgxOwxaZwV
	 ILtaLvr7sWc49M1VztGCqejFEpq9j00/zfUeGYE95k6Y5VhzNLtOrU55p0IXioiFEB8ig
	 pl5OTVHdXy9WBmWKTEp8zzQWjBN9l+JRWr54Xvs9kLearpm1ysgCBXhLg0lnzX2Vbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69DD606A31A
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 20:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db7f87b82aso170296137.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021679; x=1797626479; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=rYWPXxfIMO0VYz8mLJSB34/qFEXyvUs6+W3Z8Z21B4GlE3pu50N4WUppJtpdIQHo07
         lwJHckL84tIk9VYD89Hrq4IKJIbZWuoC+ioGdZlbjfjM6M3+VA9rTyttm8AmofKxoS4C
         t8Eb2/xhs1F45P2hsKSxEZ7lpZBz+t0i9HJIYxRwQkkeXg731PrYJVy2FFDI5lrzPzCr
         Lyg/WfKeLt4W9FBgiOaPf1xmbjTuAKSJEGJB6tRclxultt37r+LmUYR1woBdHLKYz10R
         emgxV0yxbC6uidrC598VxjsY/V1V35ME5YSyhp8jftzn56slkdvZ6cFph0AtEye3jWdn
         0+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021679; x=1797626479;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=ogAApeLxmSkED3Vct4MoJLRMnpaNGZxz+JtJbEQ0V3R1tiQ2Fvdx+byVS+sfe+86un
         2z9JEEQUGGpZaQ01MxPh9eb7VbkljWbCdhfDYbI6O4VB36HGKg71+RcLvsRXJziaOogM
         D9q0dUMCvuYk9WFZ8F2qFaRKMGc9wDwBPrsw7g1ChzjgbcZWgVon06hUZ8d2fVf8Fxcp
         6mfU4ZU0nVyynV7lL09/6Lgek+0fDtbbo1MOGpXzDgR6LdaQ1oGr4ihGIMUvLyCKpko4
         DX8SD8I7l8mQ1eAHCxphiEzNBRT9O9ZaMiBN2IjgRKm8kCPCP/DVMZQmBEmwD4fYQ+w0
         37aA==
X-Forwarded-Encrypted: i=1; AL+hErEqKdo4Hu5aOS4RH/iCD1Is7t+FxE2ra1UkBTtmOUh1btqcMSOoq1A4/a5fAk+eFSTnWcHgInAv@vger.kernel.org
X-Gm-Message-State: AB4q+uGrY5KOt7SmuFBPweuXaYjvpj8Xl4jMpt6AcEW5DKdnltOkCTjZ
	bvRK2giUQdGOLEtGKYt6PDvY1uhL36rgdxTP0BcZRnzXatAzh2uwTxJZ
X-Gm-Gg: AZFdTZchCpROfcLH6yXha6jA1bTwWSyBSUqgMlUCvW2HJlrznag+eWljy5rkp57eaJZ
	ukKxWwVFSZKJ6/EqO4mY4Wqau/hG6c1mwv7NYOAjK+ms9PiOIj3MJwm51z0ttJnqxJfzLAVhVW4
	krihPPr0zPe13JSH34woUMK8sHYN7g+meh48iCL8xTkBHiJDCYHhMJxxuadakqeoJ8GIwq4MCYd
	YSICWEeLJbU6sXECujFJNHzmGX9gQ+MGDVEh7kaod55BfVXYqo0DOqnaQtJQgfj7mNBSwS5CVUq
	lpvXHa/o+g3NvGldOl22dCt+o3GukxRENcM/r1cZv0skUwEUKIJVUrjGunJf6iwxEiDsV/GaCTv
	k07a1C04DBsxZyEizs+UnsSlrFbbq2PFmPwVY199BTk7bRETAL5XZSf2GZhfefBeqB0cCcfgXd/
	kQ61Z/KgVJMY1ZOUpA/F5914m+6W6UKEhWp8GgED+Gxf5JLHPI+c16RSu4hPNhQjDqpZqsw8BxB
	gOazpIO7W6FbTMbzs7kEA+KVWuUCFRiJystMSSNI0DYCUeD+RY6paH2+Y4o6eMc+kcux/y3IcN1
	mGxITH1DNIFwQvzRgxbo+1LXTrGpurMnLRdAaFiF93A6wgxSN610Jn7c2Vq/FczLVALG6PHBZ5o
	Dl0PJQWrboBW0fGqRGcl2Qi664VDptU842w==
X-Received: by 2002:a05:6102:5cc8:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db73132987mr3048727137.20.1797021679442;
        Fri, 11 Dec 2026 12:41:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d330b63sm1348931241.12.2026.12.11.12.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:41:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:41:15 -0800
Message-Id: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, <chris@chrisdown.name>
In-Reply-To: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com> <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> Is ManagedOOMPreference the primary usecase you care about? I ask
> because I want to understand how you envision this being used, given
> that the policy in this series is invoked reactively in response to a
> kernel OOM versus in response to PSI or some other system. (Though
> such triggers could certainly be added in a subsequent series.)

It was an example.
What I sense between the lines in your response that you want to land
infrastructure first and truly useful bpf_oom is a follow up ?
I think we need both from the day one.
Production worthy bpf_oom will give high confidence that kernel side
struct-ops are solid.
I want that bpf_oom to continue being developed in the tree
after it lands.

> I'm somewhat inclined to only handle the ManagedOOMPreference
> initially, and add the pgscan_delta stuff in a later commit running
> proactively off PSI hooks or a timer. WDYT?

I don't quite get why you want to push pgscan_delta to later.
It doesn't sound complicated reading your discussion with Chris...
But I'm ok with delaying it, but, again, bpf_oom needs to production
worthy. Something you're proud of. Something you would recommend
people run in production. Maybe for one specific case,
but it needs to be real and thought through.

> I'm nervous to take on the potential maintenance / compatibility
> overhead of claiming parity with or, similarity to, systemd oomd.  Is
> that valuable or would calling this just managed_oom_preference_policy
> be adequate initially?

Similarity is valuable imo. People already know how systemd-oomd picks
a victim. No need to promise parity.

