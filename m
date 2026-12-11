Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024786;
	b=JWH/5k5bkMkYcR4kDOkfOTSsAyAkCyYaUOgT8Zgtx8vt3dfHWK18psmkD0DMUAELoMdB
	 T0itbag7hS2Qeqrt0Ogyl6oRyaJpd4xb/ziopivoesDuvOlbXFFP3o4Idg20YDofh80Lv
	 rq2H6EQehmODelaWz9SZLZzNd5+SuunjJTa5IfWOEdg9WHdq8tiYBItWbk1IysSVBcb5C
	 FsAcP75sqDQreDPIFK/d7hq6drtjOva/vHh/4tz5hE4J/4ju15QbvfBgQ05F4VYiKq15A
	 +EhV8+BuRfcL7acxyDIegObK5RIwOhmJfpM9BQtqztPXA5b+T2voLTpMAUQCj750qBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
	b=a9y5vT4UgD1CYwpeN8JOjBbnNVzYQg+Cjf7pmnsJAn1gWYCxgv2vTKhm1pV+Lqd2AiIn
	 6HdG7Ks4Fz0OPGNYujbW63ePgVLAR7arVf7SIaLrFSg+EcHGe6ahU7gXK8H4WZn9bVqs1
	 ptx/kLeDu27R+eUC3zIIRcnojPDzljsYnt193mlxdc27quEcd0nD3T6PDycQ3iR04X6lJ
	 XPH3ARRgTLVz2A3LvazsxKQ9pMKAZXDICRxDJisKesNLYUyIR3VlYGIYn0b4fHJcIDXF2
	 z9mQar0lsE96GyJkPehJ6X/saCn2S1wVTpi59zjb8A2IhdwVCThyDW5ki1MEnoutKfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758AC606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 21:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so1072015f8f.2
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 13:33:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024785; cv=none;
        d=google.com; s=arc-20260327;
        b=W0/CAvbBYwOf9c258RWaPfqNr8AA+ctj4KzhoqEc0CZdixZ8IeR+8M/2X0jQ50fvVT
         s6I4l+amGfAQsDA3tiKdAT1N/la5UvZnQ46Nykx4P/+CbHJ7UZYnmfFHTFo5KonG7HA5
         aiasnzwvnspH7j7CbUpM/lFag9P3sDYLTcIoeOMjQN1xcKVd800MpudRByyzHNPWGldl
         df0kibdJQno2WkiDzMYggiNOIWtpxoKuDRwqxVmfasXvm2J42IjbeTEBRJMs5NsjsnVA
         oFxRJBTEe2DpQqzWYEsO5vXBof4X+Ytsy/5Mv9lxmw30LIpUE/ls96ByCugZ6vg3VTIv
         foYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        fh=UShqQbf0St+Di66d6mvLG8nA2XUn+csofKXl6vVxYAo=;
        b=r3Dd4l1NBe4g4VxIANxvDlzFU0GGMhNYKG9GJipN8L/LTpKaFSYRgl6/FBUbGdzHpD
         hCeZsiUxJk4jKA2I52HKU4uzdv8e6LV/F1UwOrdHfMuUdLEei5bbblKZzxDl8pLvwGj/
         MS/CFUWZYMOKB5XyqnsVnNuxFhK6QY5sfut9A+IBJ2YmuCI6k0cEq4wpz9HcJCAQ9uuk
         f5R07waS7bFCmi4q7yaQfe8PEeq5CiAzImAv+0dls9b20dIwTMtmqpnuD6DenWekIfzj
         +at6MXtzt+fOkJo01Xn6ccRSFTOxj0SzE9L2ganrYllPp8va/IptXaSE/TnoX2iDcnGR
         bfAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024785; x=1797629585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=V0Axz33XsxfkmeGG8kK1Q/GxZl83yf280ZtDtTokeNazaOT2TIJ/ZzhFffFY7GOgBi
         KULmL44TOkY0Nb5AHgzjnBYR79QEt1HCauwvYDVVHEMNW5FJUfCzZdz9gS+DrltiPLQv
         3JAz6jFe/01IL26A9Gachhw2WDfQlKjs4vvj/GXUC9ONwamfy8Bp00Gl2/0wv/Liqp4z
         PpX2RrWjgLHNcvGF75Op6QpSKIF1Md/2paDnOPlq78baxg28lMe9RhJMvjOA++vOIvjf
         aJ7w9bUCUN4U5ntx9Revu8iUjxmj2T4FUPFkj/zy5nNAcrwdxWlLJW+dmfc/OXEbI9No
         3nbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024785; x=1797629585;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=fiKx6hCQyWgOrIpfK34EzOVODXvtyztDl3cwN/ptOjWlBX6NJEkFdVEQVB33+UsqYI
         WWy6Dr9+Em7BG5U9ba636/IYov4es23tE0njMZviQaL4oRe4Pv/J+g4+Fx6XQB9oxm65
         ObvT3wiaZk9FnowL5LZHKMKSQVOPGoNFrCXr35/e8ge5RXorpkzC5NWboWNj1IqzxaoY
         a/yDJLY87czviwljLFVgVFXsuIgedCR9tkGDQhHtNQqZElM+x2CGodwiDEh9FUBt5b2/
         siVmovnrq+Pw630peJbhISp4wfzmsiGzjqgxwxrMExaIszNxP1h3yJYU0jW3Rt75K3eC
         Ux4A==
X-Forwarded-Encrypted: i=1; AL+hErEySnS689H60yrP2guW/PVUgl+t5Vu8DsctfuZxiBpgIwBb/w4/hn1p+6JXONOckTdWOQj7Gk1e@vger.kernel.org
X-Gm-Message-State: AB4q+uEpT/48irUgjtY2hiQCeKVVPTXkDKEqzS/0QRE30xHRsQMQRXDG
	gYtRq1Fb019ickT8vc739m2t/uNDlq3rc9sBrob8XRFD7Oq/h47iqEp8FObhuioNQAVNVM2f5WJ
	+1J9Opxtv2DxZNFxSMiWb5jjKAqqHO5jQCvclq6NP
X-Gm-Gg: AZFdTZdKtToNnZujdX6ERHjf7AXB0xA82v2GV2Usk84gTayQvk7RcZ1IS5RYEHthehi
	5CvZOk2wITxGocU5V9L1o3TTQdtFNxVQYL3RKOG0ErZtC3GT00i7RaO1ZPkfjN1MsjwSNrJKICZ
	HVKUNXp7CeMuBCdUMuDUEjjGcLm/fccUPJI/IiNBiHkxp32suMG5t4ZeJBXiVswjNmmgPcga0FF
	ah7B01ajx34vyDB87xW1Gdfahzt+OQwTJWW/2Z4ASJY/Lol5y72edemOir+X1NllWSw2jIOwxsU
	LeYB2g/Vq78Zm3LGq2DoZxIX+o4CiRYBlm8Qm4ooF+3vdxRqw2/rz0BwSxOYq8XuI4JzrOKRks1
	7mGpzXWGVp0BJ+SQdarfbQYbt+dZEJTq4HnEMYFKo6/v6fHsczAm2Ue6kbRI=
X-Received: by 2002:a05:6000:4a16:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4e33e9768a8mr6894033f8f.35.1797024784184; Fri, 11 Dec 2026
 13:33:04 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
 <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com> <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
In-Reply-To: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 13:32:53 -0800
X-Gm-Features: Aa3M54o2Thpo1Uz6vJAK1jdV1kd_KiNxuBGBg8-X7dvNGamZuD7jQL-XXd1qLao
Message-ID: <CANgfPd_tK9B612LuPzASVa4EobadbAgRTW=9dUkOH7hpxUHLeA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: chris@chrisdown.name, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:41=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> > Is ManagedOOMPreference the primary usecase you care about? I ask
> > because I want to understand how you envision this being used, given
> > that the policy in this series is invoked reactively in response to a
> > kernel OOM versus in response to PSI or some other system. (Though
> > such triggers could certainly be added in a subsequent series.)
>
> It was an example.
> What I sense between the lines in your response that you want to land
> infrastructure first and truly useful bpf_oom is a follow up ?
> I think we need both from the day one.
> Production worthy bpf_oom will give high confidence that kernel side
> struct-ops are solid.
> I want that bpf_oom to continue being developed in the tree
> after it lands.

I was mostly trying to break things up to make them more reviewable,
but your desire for it to be actually useful from the get-go is very
understandable.
I'll remerge the series. It'll wind up being quite long, but certainly
more useful.

>
> > I'm somewhat inclined to only handle the ManagedOOMPreference
> > initially, and add the pgscan_delta stuff in a later commit running
> > proactively off PSI hooks or a timer. WDYT?
>
> I don't quite get why you want to push pgscan_delta to later.
> It doesn't sound complicated reading your discussion with Chris...

Probably it will just be a separate patch.

> But I'm ok with delaying it, but, again, bpf_oom needs to production
> worthy. Something you're proud of. Something you would recommend
> people run in production. Maybe for one specific case,
> but it needs to be real and thought through.
>
> > I'm nervous to take on the potential maintenance / compatibility
> > overhead of claiming parity with or, similarity to, systemd oomd.  Is
> > that valuable or would calling this just managed_oom_preference_policy
> > be adequate initially?
>
> Similarity is valuable imo. People already know how systemd-oomd picks
> a victim. No need to promise parity.

Ack. I did like the ability for folks to use existing configs.

>
