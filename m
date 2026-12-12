Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100853;
	b=Ldcoo4wcaCxzIRh4rLwHMChA2txOYPnU4Elo5h3bXhwKG/kmt4iBET8TXorDzVkYLAIp
	 gM9yuO/cXgdezODObmrl0D3Db0Eh6Jszn0c9cwisj/RcD2ObF27X1asMSHPArAspPsseD
	 p9/O7eb1+VWhDEkkhU9mJ2/+U3VRdOBG9Ggfk0Tqdntr89au8rcc/40kgBVM3A05PM/No
	 s4HibCEqdYHbIrtptzM7AMymA/Kdy9HNfphZHy1ckDXXvTDwUMzJ2tKrAkP6lkr/GLD5s
	 YhFOwSm6CWGB2eIJ4E9MsM2ybdGWrfZyoDH1vX9RaT8GSjsXTHQe18qVmyRxbFrUAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
	b=iR2mInyI7tNUGTlLlyhGtkvW9znfzx6KP7y/81Ej2uLW5OknzvegX+owoNPWGAoo415h
	 fplGRSP+Il5c+38zirX7iHCPYStD/azXtonsf5gY5gKJDfOpADGHM8iDYHAg/iA412P6n
	 eCypnzVdZ7U7TZZa3/KbnzY+J+E3h+v/YvBN6AkpDXCCo57CZ2H6j9+qbmvWN3TwNXMUO
	 JDcLuGVK+7dUKKgfxkHhuxFWHU29nBah8sD0qHgTAdNi0/NoHY8sW+L7HjxRaqI48ma3S
	 yKl9d8VimKWC0TltJMn3ahROSA/tjt2WXjqWChWUPbGXT1pjXhs25TTQBFWUcw3zqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60382606A325
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 18:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60382606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gdFoaz6I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso14064425e9.0
        for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797100852; x=1797705652; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=gdFoaz6ItvnEMrx96k089dm30pcdog09cW3rYdzLAFvstLjgo7VA6ckBJfssZWMD3x
         iOBjeL2Aug7YmkLwHtfLn1Turzpf1JYvPhYeS9EMZCnRPuMDDa1q+ZbifFjNm4btWmNr
         ZkITyjdgc5068O0oeZP2tPmLwMrrPruGXCYqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100852; x=1797705652;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=i4l0vAGBAr5d8bOQgS1/5j5SgYvCEVSVOFPskg53PNPEcDDqxW7Jk6DE3/DPHgWXJA
         bUf0zQBCoFi6UcAQMWA/CpZluKqy+BcBe5DQR166tiUfDVmK0uFJc4wOGaN4FGOLPbLI
         MXHXqirZJDEZOtO7Q8GYeAJ9eqXZA/KQxht8UI0t4S4KCKL5Ktf/VBszvJJAMWnuX6dT
         tcMEz/c+PtIVcIvLhvQQ5L1qrvo3l89CZCVwNUWeqrfzgN9ru+0PYgZzkJVSDroucWI2
         h7IEqYRcqjXqCBMUDZnMtFEVkhkmLnvFJ2jJr1ryPidFhybfZHZHGUp7Rh36B/zWI0Je
         eFVQ==
X-Forwarded-Encrypted: i=1; AL+hErHoXuu/Ky2KrhjjBnXf399Org6YOf72JsFnZxb6RpzvFrNEn26fgKVLUBq/R3Ucvr+lBKHu5wn0@vger.kernel.org
X-Gm-Message-State: APuU4Z/p398mx2LCLekpjU7RVPGDpZ8VBaauUth65ZkvogvNhn8eSJI8
	sOAByJnNuawO/At5H+IN5CD9sHBo/dysjq9myHoVq9dB8fu5b4BUHiIQGwK3YpMP0kg=
X-Gm-Gg: AZFdTZdOricjRFMHLQB/1/fkvLn+HKMf00wai6fHlzm8nbqUUX3YY9uVDBoKdOT5Hwp
	fDJXvbgCy12gPgE+yyYY3YBqOWyj2YJmHAZI0xzOgsE3Kj+CI+gQqN5WeE60fKovgtA6S6GXweO
	T7EVvTlQu7drbglHO/HuVVJpr6xVO4j540kYpUFJp5LMLtB9EKZJuva4AMjNOPyT0nHbXp/bAfr
	rA3v1/gMifymQYXJ+tw1mouCoberOpmgTO63bv6exz0Csk74KAifZsmhdgQINeDHb51BIIaFRPd
	yiu6ZY99tuTLSWwviJbIRfagERwMjaI2QcuyH1xbNUDIqlILJgFXrg6j6FjCLh4F4EYZLssZoja
	n+qQIP1TnqfXWE8IbzVDW6KIPMSOytq3bVrN2OQ6j07PLTQFN9p+zMAVZQIP5Q2bBKUNYdJHXxv
	a9Mhk0DChhRS4gMnQ4ueWOM1KWHyijIfk7ykM8p8FC8bAwNOX3b3W9u5964WkdrzMHGqr4PAUM5
	Sv/JHbsmYQectZqlBeFkCrMdZo2KOqtP69yXPdADcdhsw2287iEKIlvQTIBZZ9lxcutuAufj/K7
	kEmMeH3DkLsCPc6dl0wA7nI1te/l9sCox5dU8cjyPlHUfMaLXYGhyDfbO6dlcMYiQph2JnhBC9W
	NM/ODbFHa9itlfRaRIRqup65I8meKCffU81gyC6jXEb+kQQn/f0ejqa/NhPo72djY71WnasYLtB
	m3tWTglh10frQmqSuOT/hrKVgu+ecAY+Ewf+modvf/zi3PTogy5kFX8us=
X-Received: by 2002:a05:600d:4:b0:4bc:38f2:7022 with SMTP id 5b1f17b1804b1-4bc38f27139mr12467055e9.9.1797100851698;
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm210738675e9.5.2026.12.12.10.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Date: Sat, 12 Dec 2026 19:40:47 +0100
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
In-Reply-To: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
 <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Message-ID: <ax2VLxjzUfsMNim4@chrisdown.name>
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

Ben Gardon writes:
>The divergence here from systemd oomd is that if oom.group is 0, we
>only terminate a single process versus systemd oomd terminates an
>entire leaf cgroup.
>Not sure there's an obvious answer as to which is better in this case.

Yeah, I think killing the whole cgroup is the better default here. There
are a couple of factors I think worth considering.

One is that systemd-oomd defaults to OOMPolicy=stop, which means the
manager stops the rest of the unit after an OOM kill in it regardless of
oom.group (OOMPolicy=kill is memory.oom.group=1). So a single process kill
mostly ends with the whole unit gone regardless.

Another is that in this case the policy picks the cgroup by its pgscan and
memory.current, but then kills the first eligible process the iterator
returns, which is usually the oldest (probably the service's main process)
rather than the one actually showing at least some leak heuristics. I did a
quick test with a facetious setup and in the the first OOM, a 56K parent
was killed. It took another OOM to kill a 240M child even though (even if
it is not the cause) that would contribute far more to fixing the
situation. By contrast the traditional OOM killer went straight for the
child.

The rest sounds good, thanks!

Chris
