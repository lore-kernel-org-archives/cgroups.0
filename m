Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618745;
	b=F+MCeetoTcO8x6COGpVB7kndaMyP5Lnvu3ybaIxltfP9PEeet1zQ9gQ9ONIS6OFJAxvf
	 E1ZZc2Vvl/NSyOCTHuVPD8Xdt2HlpskqzxGs94db/2TF/vHTYaF/cAGxZaX94eeEAmkJr
	 /qk1rA7KNpm2YnmpFrUvRWA/jCwfQfZJpCLluW+4IPHYUWiV1R4HIGVmSfaXeDz8iauN0
	 z5pZc9eT6ZNPm7mmdv/sHwkiH4pWKdbNkxqyB6b/hLaxnjAHOIy8ZhMfCC91efKMV2CP6
	 khXuUmYzcMwtGoPjUHYIyz065quSfxBXfPx1a5pJuGrsBykRSSlkV03GcLDNyyaMVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
	b=cEGSsI3bo0Lxp0ZVJ1cUBTOCt7jhNvEPu0GgVHSN8FA5exTJiMO6bA3JKKNzZWR9/0sc
	 3GIiBt5ARf8LVlGmd1gJo10bAiJK4hNKpHDrcKpKgHv0dDo7jqEKntA9MfOLUDjK3YxzR
	 36LPj0t0ks5B6ChI6Cr/9+cG2mQeVP+fPldoazTSKdCLsrxbzjul/jTXk3wvvOrO29ofB
	 M8n11Oz9CKd30UEWuO6MEfQxBC2CS0nX92fYiBpcvYFmdsFgYzZc8nEzVVY8FTXKfuErL
	 2DhrwO4GFYGyBmBNqQJjTdv7dI1mr0zyB6KC9SFkL9pxAqQ44mJT0+p7vwMjMF5miEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XeTQ1o1i;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C348606A31F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 04:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C348606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XeTQ1o1i
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be1e468a8so1796436d50.0
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 20:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796618744; x=1797223544; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=XeTQ1o1i3FMLUASNhdQzJzRvXztcQ+89KJ5vzimEGMq/seh8sYFPXPhIz9mWiAtskC
         z8BLTOMqZ0QCuvGOi/bIE8QBaIy9HE53ecXNxjdzSYabmjLXWRYiTReEMAKM0ZUc9+HJ
         BCgAUY0rwKWpQzaULI9O2ERr+IzNU0A5k47pU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618744; x=1797223544;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=AYolIzyz61lBQBdI6DTbM/iBpOOcqYb7hiYmX5bmUVhN2S5hQhIoOL14jewV76cB4S
         5Vi4E0G+/kHiEk2YT+3P1EK9FE/yv8+daVyQKT3QzQFOe2Rg1r9DKGQiWIR5GOdUi0+c
         YgJjesegjigIWg0q/Osv4Cw+oxVV+2+u7F9sBkJTzEGWpp7WxnfQ//qlmq+pXlU2NuYK
         0cQ7V1rgjCOAG+alp/IJ9JMfnu81K0vEtXDBp83eyrdFHkr7nORg5uSalTJYaI2qcbPl
         WhI/wYDdzNeHYea+dw8MA6HE4+FH3JOhffcmKk9nNf2kNlGzKkqi9xEiyAFm/DfTiHhF
         cPpw==
X-Forwarded-Encrypted: i=1; AL+hErFr+1KV+5C+p7XiyDeN5XICfSJUxXIEHghLGRI6w9wq85bzGahZ4xf8sdn099kxJNgbr7Z5le5j@vger.kernel.org
X-Gm-Message-State: AB4q+uFdrZ/XAlt3p55zop6+h7BbdNduqWUeEQv4O/oAIW7O0mJMfFDY
	7w2ZymT7lSIbzhBvd929qNV6uYlemvRRaD+i5hMyro7owAC3qzl+owbRCJAugfZudfc=
X-Gm-Gg: AZFdTZeulc4qvA6RlYZch0WgRLCYKYyG8CKnVA5Wqoej4JKhZ6ZvYY6ktzMJwzKwvvU
	ZzYDKkr5VE6GmwHXRp3v8o44KbiOPXBd54wi2Rm9SeVE+k0r78H5LZEZggH1kOodLTB6soS/k8v
	DcFCR6by1iHoJK/k2U6Qf+49VhO7YBUtuI5l9T+IWGC58fIZXa7tR/qyO8RlAkjalEADNavvHSi
	F2bU7uIjMAG7SdOx+1Jcp56Pr2AVK52QrmNL41MQyIwvVoT3eH871umx4DIoIjljmg8lfuFn/g3
	Z9AS7H+ujH0b5QV0G1QIa+XgbTn/VYGDt2IbUuMnRMPeHtnvGnCtSHD+o6d4N2BV46msynZJVYX
	wYZBdQnd2OiTshSH2RP8pxUTuIEgVg920HQRrkzZB86N5VvVOie0gGxogrKLZ+8ZgKM3SFWd9O2
	cFE/RJKzqE/mJCE9slEjfNlDCWV9Ti+No8rPqFTgba1H1n2at/vFfm1Cpm9LuBscWkalfb1XQRg
	bWbECU1ASIkoAr9OIkVeMwwoJ4dk/X9fv4Ac1qprpJ//jM1BtT71qHnxsHWL2g8VDM1m/9m7cQN
	mYP54lM7TRiLXfUxvY5lsIQiixJoQL2TUfp2vpPODO09CxfTkQ3gC9Z2Q1tO3uV7YPIxldvhqrv
	FSBWwGnrp28kFfVjtZJiFync41ZUWR3jOCrZFHFlt2SqJnsZAyW+p4Eqzvbd7f5zBrQs0vGIxCE
	t7ell6M6tgKRgLfUOJ73U7sGvPuR6gn/ZJ101miY0PS10fO7Rp5Jdbn6lGLWr4VsYbhRI1QQR/f
	UC+WsB8AvqRlyCf8iTPRmA=
X-Received: by 2002:a05:690e:a42:b0:67e:ca9a:1f93 with SMTP id 956f58d0204a3-67f6ec63800mr4286626d50.41.1796618744365;
        Sun, 06 Dec 2026 20:45:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm4288260d50.8.2026.12.06.20.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:45:43 -0800 (PST)
Date: Sun, 06 Dec 2026 20:45:41 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
	when MGLRU is turned off
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Message-ID: <axY59QWm-COPkVam@chrisdown.name>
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

Hi Harry,

Thanks, I see the warning in lru_gen_exit_memcg() and the skewed nr_pages
left behind on the parent and have verified that this fixes both.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
