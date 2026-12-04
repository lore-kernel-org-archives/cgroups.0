Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354711;
	b=0eOwbqw1SusInJX/zddf+WzGSbsOAS4AJMOqFdPkdLGXccPyo1qSQ9At6A0UaANrQFMV
	 KJVED8i8G6mx3Of51DnZ54c0bjY48GdKzw+Ypa4e3zYwIMBjm/VzY0anN1L7r/wgciySk
	 PdDKRPyFREyAg3PO3looafvtS1Z8GnUX8ta+wuNk0SrgNwhOu0Ep4cli62DKiT7sNzzD7
	 sTNYV5FWdn5SYiZCDO24R3LK5sm3/u2HUUsNT/zzHaGRw1xxk7U+/2VGsGHkjz5ZbHGgV
	 UUWe9IkMJH3LMAK9/RY++lQcFQBVY4y4o7Y7k2T3rXjfoeuSwyVx/gEAyMvg06X4lIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
	b=LwCrevcIOnlBQqyuSsxsP4D8xWhCuN9xEGK1xnmcpqaApvq2ed5b8KrIdhKolct/Mj4e
	 9Z96VBG+eSLLWrhx9xwOCGNDN6AKTAhrY52sWtho3hmSyerwngoJWmJYqtc4cylfv/A1r
	 5kKDq1LKOJ8IpehBkvYJXt2docmIn/oQWGY3m9MjJ+K+FLl3LhOid80LWnNhoeyVHKExO
	 wvDrTPwT6vN14x2kiF8I68t/v4Uy54lYksk4ylH3+Qq7XtZAaFCWs10jCclETrD7ABmZN
	 IjOTaYTJ4nMzw7A5UjA9Gc5V1uqlYohyy/jmgD/td+/18nQhsqSOGu8Q9oZwJYTHz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C89C606A68A
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 03:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C89C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so352730b3a.0
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 19:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354711; x=1796959511; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=R+qzw5HL/PxLNTNcpDjD8C22ePw0IM6sTnIo66Qwx18uObrMAYgq1q1ezolrlNPAkX
         UovB1Vzey6t6E7iZKUz2WJVwFSHTdu+3hGzeY3jUQ28e0bsrVETI/PupuKxycLtwNnqf
         C6+Sqd2q74J++0ixMZvmWH6sC5Fuxmq2zbLr4tCgPhxNkrbSyW5hr0IIsNFVjqj96ft8
         JbmJ7uKGccA19Iu4o0Ax9ouAoJikqiJNR1DTwSsCJ8AYQI26lDXi3fzq8D6HY+sAyfCD
         uc4hWoaOm38Pd3ZGg4f/cEnZoPspoZre9Il4QnWTOHAXpgQh44CO6ABm45lxxfHBsP/T
         ALyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354711; x=1796959511;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=YNMS/X44BVRr779QtSOuBsvvjg1iqZjDMYV2O5XejtTk+8LfFh+pxDbqBCRjOF2r4/
         uCSiltQReDvqOU/gy/BtMy6a4iDgaXWQeGnmg5eRlZtt5HY8cC6SLlTFwaZGE3UEXjZF
         4wTmTx/pVs4gJBH74lr7kQPG/fiSNgX3iK/c3OKgb/ybVukKemmauV2fT8tWaLmrdEOb
         ImvkF7DtMj1iTMt6CaBoAO+ellbRkTwr413Hw/knDj2nl1mXMOUfPDm67/EWKXMTnqqD
         U8cv61kJaP2Mo2a+K5YIWv3Jq8qEnsvEs71ho3VjxZrJumiMqH7MTiT/aS209300O6wt
         1JGQ==
X-Forwarded-Encrypted: i=1; AL+hErE4FH4F1aiJ+ZSr4vfBd72by4zh7TNK0uVwRXo5OgswOdbe0VDoACgYbBgJnglJn3L8H/9QbPAY@vger.kernel.org
X-Gm-Message-State: APuU4Z/9V4rN3z4ip6ZUJ5ZLBhhGuePn+6kbuLGjTY0ElWtaJpi8PnG/
	iyorsNjrFq0gKcDxdVPgWeyuh6Dly9lgCvZ50eas9exuF/qg7FNmhBaI
X-Gm-Gg: AZFdTZeFH9iN1gM3ylnMqg2oicz1jrW2yCX2pzSAeiRKfnJ228pa8lG7KDCf6zfwzHc
	m8gG/TKcJr36IFXzqXa4AWuV8Y5JCl/WCiG6hrVpf2QFAh4Ui+yiYzDsUHP8PJTfcca/CqFiIdD
	JoYc32kjTXRdWWnKv5YBr1+n9ffZJlGmFATuWEEJSB5+tLfDzQLJBTai0Ovtixoh63oqKNbDLYZ
	kyPySzVTfu5SXMc/y0L1PmDpUrPrWBvTaZrIFez8kLhpUOn+yboPRMPbD8QSECjJ4tu9dL0u0W+
	lNybBiCA9EVwXiR1SHAIMcrz25J+gjmYQhx0AkJWtTgEyTu8AavoOyfhkojP3QPwPez9jT9iw8A
	UVD0nmkyDnQ47an80Nu+Ou3Y5RbOS8Ai7CohdOgyN9NXG0L0xKN0LH8Bw4WA0FcpsIpDeJjytMB
	fo4tDjKynW2+DZ8A76+wzjqcmMKuqPcyFLy0SYdgAevtbAZ3/TxZUv2xSx/mn/XzbqPagjp4U6o
	ZLCiXtv6Gv3n4+2J0OFEnKGJ4h3C7JuAcBDTyFTczSRFyEP00nZS1G7SvYbzeR3XVYMMCbW4HRe
	wsZy41mrG0PmO4GX7TJ9PEGnVY5EjPNGOzVe5LZCCU2ZfUm3oRwtCOlRu/6ALq1nXEc+0m0Cfhs
	P+cMGRXC285TEfwd4IuqpJUYY63Kk+kUy4Q==
X-Received: by 2002:a05:6a00:4aca:b0:893:8a6:3801 with SMTP id d2e1a72fcca58-8de2cc49c50mr731042b3a.24.1796354710404;
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm568677b3a.31.2026.12.03.19.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:25:09 +0000
Message-Id: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>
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
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202210415.517651-1-bgardon@google.com>
 <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
In-Reply-To: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Ben Gardon wrote:
> On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
>> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>>
>> In v3 we agreed on a production ready policy that users can enable
>> without clang and kernel sources. Roman agreed in for v4:
>> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
>> but this v4 still doesn't have it.
>
> Ah, my apologies, I missed the commitment to the policy being ready to
> load without clang or src. If the systemd-oomd example is acceptable
> for that purpose, I will figure out how to make it easily loadable.
>
> Otherwise, the first application of the policy we have at Google is
> proactively terminating processes at a global free memory watermark,
> above the OOM threshold. We use this to prevent low priority batch
> jobs from affecting other jobs. If that would be preferable, I can
> include that instead of the systemd-oomd implementation and make it
> auto-loadable.
>
> Please let me know which you prefer and, if you prefer systemd oomd,
> any feedback on it.

Not familiar with google one, so which ever is more generic is better.
