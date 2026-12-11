Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019667;
	b=c4Rnufn4+LjQN2WqlIRXqJXJOWatqjyqU+Zv5P8FNR4lQzxZp6xACNKZG80VUKre88Ay
	 ZE54OhLYN6kvG/MikMFy/WSlrU7jqJVvyMLkOs9kZjkd6OuwziG2Sd2dqSW4eCjSorM+e
	 Z7d5CYxpg9SEEDPi9yU9PVTYF3q4HDDd7IXyakRLV2M3rPEqIhjEs9SY5yQT87Kap4sHU
	 cgJyaO9CpTF98TwI9RoHL0drUJ8yy1L32xAVsnrj3tHDH+RwkELu6teTv209mhO4C/IL5
	 By5JZQlsUS2V9G7de6eMm9c7HYjkbr58Hr3lxD47RL4+ewBJB7ApfnbCiQEj1UIR6yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
	b=huU51twiYYtzOsG9mEe8zJEsXtOj/GbYFXD1stlJC2ctuHsG1fQRhO8lyD99wMSeW4Kr
	 +JPMnUHDwQdBT+RsLeEw1crT1/CUVYJS40EH+to50m3Z7EBLictpgoNSU4/iIijoN6v6x
	 hHOdjZOA88Y3ICaQBwOWe939xRbUTPgCqvTf+Cl8KEsDkf7cSZ117hU53ZineNu1zPOM2
	 FoEKHznckvK4YWCoL5Jv6l8B6fHxOb4KWcS8RfqfwB7T3iMeqN6JtMMWAZZvBZj2v7L/f
	 wj5dbkxUMkBsqz9b26OJA4AA8fskUxZmVMYflB1yHpRmmmAAZSnEEEILDB958h9aoaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD34606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 20:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TGJbjBVt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so10223825e9.3
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 12:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019665; cv=none;
        d=google.com; s=arc-20260327;
        b=YIxKJKOnklUyKHTiIHyj7Hd3EIEn6+PgyuGS4YfmNWWUMfOExFn8wt8sJJNgLo1ReT
         YAzrfLf/fc1HwwQeDLg9v5qNEoUzHosiXVUtnBqg17tn/+xD87O8AtwtK+k5dDTqzOAm
         RsJzezUtJ30lUbfXiIqnRrEjCUXPgYPH1wlGi6v4fIACHNblo8DANHHCJIJb5BjsRpJg
         1L8Xmo5UXY98j3rwsIe2Ga/0LY+2YMYYdgNHODck9galli7+E+7R4w9WJg1HWpFznoLT
         fi416qZSmFhohVnHKXNfRWYipQF79lwIC9vy76qj+3aEzT7HuBUfZrIUHTbg3ZdbQ+f/
         5xIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        fh=uTadRscHbz3AMv99HknIV6zzgjCkm8gQxzgVYBQ8Nvk=;
        b=fXDnzZur1lgZfNqNeCxz0y2Svtp/T8862t/wajNPfgiaOK8P2g9tA5ujUadUJpOGSJ
         aQdUfDAPs3PA6OxlIZVkeByemAjkWJzJQwq75JPZCRaPLUJE8glNjVKPWmlJiKZeEAvl
         NjOuO38UAXnfrMDSoVWgYJ0K0vd7Z6/wT0W4CD3wUYe2mtmm58Yj0XxICE/sRANm6vD3
         gJNNBo+mbGIj6Zlli6U2iB0kmjQUmXqSuVwS47qADYXG78UPwT1wbhGLgZRtJ90wWYbD
         kofSUo142Ak4TujcbarwjtQ4Q72h6KehBy6JdTaRPaGiLcrgdjLq6D65clxaNQoY4GAq
         Fy2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797019665; x=1797624465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=TGJbjBVtV1i6tGtUaaN5GzDUVDrb0i+9tNVL8ZWTYMsxLyOre2y+dWRBDuLCfM4nfE
         +zkDe/oEfclk0gHiLhZH9AYd2EoljWwLp+EdqfAMXv+3DvaScfP3sAz1xaOno0d/WNkt
         Hzl9phDMFcdm6PoSY58wgqnLYA3ooPxCKEbceV9KR90Y2RXd0yIXtXVp3PCn+818EFFw
         Bw8P48+dtcNK5TWQTSPs9tJs8dWKGufgtI3MU2HK7ljko9PIWtZVjc4Nw5LhW7PqQEwg
         gURPql+28l600wE+e7MUKt62VwTAzzgIIZA8sV8jLKLuZwhKlGUDqm7eX5slbQZLm9rI
         UWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019665; x=1797624465;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+i8hxMDge5YvxwqUimcS5y5YjJ/9YZInYVD3yw7tflo=;
        b=hVwQawMbk5sUSNBxpTkMUSHxPN6CyPl9Q7N9TO5gCjWmKRtFsNTUcHbvkBIEkU7CWj
         cf6EPFCZ+uQs22KkV/w0Z9wZAPpoSVSQE6CG1QKk3Q8+zH/ghbA4A5AvmdlIIBXq3AyZ
         rSXCx8q/jpCBrFkqif9mOtw26Ira4CQW61uDREaVubm6S+D07usUzOxT7XUbvMzenWP7
         MK3foX20gXYw32FKdmvENUH+I/KLZQViMUHR3SMNuAihn1h01Kxq36KrAEQKihEwdaW/
         g2suvg9rJqsyqtL1lT2vh4OuhtKgmhNu4Tx/fRrNziBs0ZS7iAJ4PY2m3Eslrsx67uzC
         pQYQ==
X-Forwarded-Encrypted: i=1; AL+hErGU8kfqlbxxFQRkVWQN5YMfTqTShSpPo01XgFHrWN5KOke3ywOcrgiD7i+E107KMWkOz7VS7vxM@vger.kernel.org
X-Gm-Message-State: APuU4Z9sArCwcnhm9t5Homs6GuswvUTQafxv6bonCG4lbhIPrITamUHW
	6NlcnzZweIC4d4voWTw0oY1UtHc4xGcWiI+HghY2U2+gUY2qKxb3/tDp2IBKY1AUPW/f1DN+7fw
	5B4rM/G+23cCCLF9pMdMVDRxrCHpIhe+P0q6n9DXS
X-Gm-Gg: AZFdTZeJ32nZ6cq+sh+ADHoPq6oruYwAfG8DRhC1Qh3k/VRYDAHW7b7VQThdU2yvLwA
	qWhtLl5sgepZt4HM2hGblS6mBN5GNrf9o9HkaOxyyd7siDD7qbz3R/osYorbKIn7Yl37kPAuf9f
	Xe8Lb5UWA2mpkX6RZXNrXSAwaSgKyGfGvCyBu678sJ2M1Y3SYllrS/jSD87hB6uamn1G06CdvEN
	xFxCFTsJ+BKGlANZxGrKmcOc+3/KV1pTXy3vwO3JLCCCyhfjPzyGnotf34DkbXr70NV0366mwLS
	F8Ffdc9SblnFGVM4MnFYK8PqODQ781LilSikjRAhMeY6IVGML05Iz5Pu082P5DnwSWCJN2hI8Ig
	he/Z34nkOz0jOljqYc12u7hD1A4ZNSevhNPlJJ1MQMvaF9qm4VZ24yJmWzR4=
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id
 5b1f17b1804b1-4bc27a12ee3mr75442695e9.19.1797019664950; Fri, 11 Dec 2026
 12:07:44 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
In-Reply-To: <axpCEDE0qg3Q4EhS@chrisdown.name>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 12:07:33 -0800
X-Gm-Features: Aa3M54ope1H6Ph3h_BmwrJvn3eoeX0J35DxeGHuHWhazBQaklig4WpKJBjYzAQk
Message-ID: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
To: Chris Down <chris@chrisdown.name>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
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

On Wed, Dec 9, 2026 at 10:09=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Ben,
>
> I thought I'd chip in from systemd(-oomd) side. Given the title I get the
> impression there's an attempt to instil some amount of similarity, so I
> thought I'd have a brief look through and go over a few things I saw that
> are a little different :-)

Thank you for taking a look! I added you on my reply to Alexei in the
cover letter too. I was not super familiar with systemd oomd so your
perspective is very helpful.

>
> Ben Gardon writes:
> >+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
> >+{
> >+      __u64 *last =3D bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
> >+      __u64 delta =3D pgscan;
>
> This is a little different than how systemd-oomd does things. In oomd we
> rank by reclaim over about ~the last second. Here the window is since the
> last relevant OOM. So that has an interesting effect I would imagine, tha=
t
> an idle cgroup with old reclaim history is much more likely to get killed
> first.
>
> I suspect you want instead to have the policy have its own periodic sampl=
e,
> eg. from a bpf_timer.

Good point and you are probably right. This wouldn't be too
complicated to add and just cache in a BPF map. I'll extract the
consideration of reclaim history to a separate patch to make things
simpler.

>
> >+ * Terminate an eligible task in the chosen cgroup. When memory.oom.gro=
up is
> >+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
> >+ * recursive group termination to the kernel OOM handler; otherwise it
> >+ * terminates an eligible task in the chosen leaf cgroup, retrying up t=
o
>
> Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=3Dk=
ill.

I'm not 100% sure what you mean. We do honor oom.group=3D1, it's just
that the kernel handles it, the same way oom.group is usually handled.
The divergence here from systemd oomd is that if oom.group is 0, we
only terminate a single process versus systemd oomd terminates an
entire leaf cgroup.
Not sure there's an obvious answer as to which is better in this case.

>
> >+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs=
 can be
> >+ *   supplied through oomd_policies, keyed by cgroup id;
>
> I suspect like systemd-oomd you will want to only honour these on
> root-owned cgroups, or users can omit their own delegated subtrees.

Good point, I will remedy that!
