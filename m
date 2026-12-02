Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245475;
	b=aoBH7WwMVmX9nXjiyo+gCazDWfN9hxhED6VGERYUsOqEGd/FUrK4x8KFKUsrghYQfsD2
	 kLCl9kQX+I1Znc/pIGLuW/QMHUFtX0B4Oyryh7kxWICsScAqYElx0q8s/oBzboFP/Uq5F
	 0mXw4oEDfTjr2trtmRPlJPlgRAETIcQWhuokGpsO5KhNMP9M7oPuCipJLCFkI9FPHBOuV
	 Y2E87kofowHfmI6o8wbbNQpeUrQSNKCO5RVZiC9XfCwDpk+aGzA6cjDqif8pM50b8vvYd
	 sk9Lt7sFhSePHkKoavhGa1d2uJ9sNZ5xwG5pj71znaeWYQdJcJ667k6wVJW5RwMziog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
	b=xdCk7oRiXLYYFXycQ8KZroCd1/yf0+d0vpBmSZe/ZDadwa4Mhaud0FPGQVYQFZj3la6k
	 fzGJAjcn7msZCOAwWyM1dSduKjS7+FS5LILCU8L1cU84ZWj+fdd0qdaluYB1KHSYNEJNW
	 GvYhdqqef07i9kNt1CbiO1gZex926nrzACtXvFQeGGlcl8KjPdJABwy9NSrhE/vqceAn4
	 qffeSkFCJqj7hpo2RVB/3DyQ8Sl6VhTPeCXCONLkj4bUEQSkPX0kXoq6s+XCz/yJr524x
	 ki0u/LSnOoakUskwyvwhvN9TdGLkROqXesyjNKRjdXHI8vmSc7MRamwHztPpWU11coA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E4060A261F
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E4060A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnYKk1je
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso14867444b6e.0
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245474; x=1796850274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=OnYKk1je+LfW72k04CFbnIdfauitkgC3AZtdbsmIJyyaidE2mjYkSvvpCtyNrqsCGl
         ONm0PQBRBEkzkakGNcpc1pWKKoQ5IK511AMTBcV4rgd95LMTBX5s3OPxho3AYL6CV9ZO
         399PKWvYfATMexXc1EUs4TMjve1kySuITOdp4lD1ucPTRHkQqwlb6I9WGRatZ4Q7L/Rc
         cphQRoNA2Z3S73njopRCymevui1rx0FpL2iGeqjRnJx8chpU2OZ70yzTFDEr5e7o52Xb
         vSss0LXqidKbUTfG7R/kC9/gWhO/kc5BzrhM26iYdpZcwstzJiwDcB9dnJfojrErKgL/
         T/iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245474; x=1796850274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=mZWv0n8w4IgRdF1UC4SK+/o7ciBPicRQZrZHmD0gLdZp0HK+GjC/63y8t+r8DPPkAD
         L2kGDjxkgfsg37QWHoWAGiO/W3p+dgjU/ZWYQagcNa57XLOfGaxKH3W/jQoEhTn5ktsM
         WOotNSZgO+wSoooWNBhCB8rJhCkMQT0SQkDwtNPz3IQumPZhAtqj+8IncqkLpeFTcKFs
         CN1QAIGJKMuBujZwJ5jdqgnQ89dRMnGH3tIc9j05iacsgQjn8ZhwjgiOrT0K0AW5JbIk
         lvTFFghmMO3mMyosuC+HlRyM9TqqBughXVoYfJf0b9ef5Sktg/K1k1j0oSRq3jGD75Aq
         Sx7Q==
X-Forwarded-Encrypted: i=1; AL+hErEguI5srspsvj8pFw0voI5+PmZyJNIWNGmX1QLHOkdFxfB2JvlJi+mkkAGCROYZdgXjGHcxKRbb@vger.kernel.org
X-Gm-Message-State: APuU4Z+XkcjFoFOzjR3BMQEJrj6gHBXPDKQZf+KberPH5dKeARm+k3Gl
	0SMD0sD3ukRhxsOggPtWnQhrNc/DUDOphSXNJ1q/bJikDuAn2wuc725wamRHhlFLGRUQW0Ae2YN
	FfFmvEIezgg==
X-Received: from iouw21.prod.google.com ([2002:a05:6602:355:b0:9c3:a521:d29a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:22e0:10b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-57e62ffbb39mr17194557b6e.63.1796245473893; Wed, 02
 Dec 2026 13:04:33 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:59 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-10-bgardon@google.com>
Subject: [PATCH bpf-next v4 09/17] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/

 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..36651bf5533c 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -121,6 +121,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.56.1.911.g883d8bcb20-goog

