Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751529;
	b=aXyquXSUmHy2jx9fIz3ZYDPbG5/keWWqfGbIvn33JSvbXwtwYQ9pzWetev1zcGOKfUKl
	 BfDg7HXpN3q6pfX1/6XZYJ2ulq6ROnejPt429rlHUd/eA+FY1DuN3aoj2a6u5VMOUwrtC
	 UVIS/PubRqyr2Gf6gbflevfAtpTPZhcMkcTuiz/YV4Mt6kT4mIFHqWlhcLuOi5ea0hscw
	 0WE2DzG2IHcXm+8aKEThxMJzU2EsKUaafaXZafsGr6JNcOXzqhq6DBufCSSM9vXZYoi1/
	 +TivwpJKi4JZEdQQyDUEj6EA3njtGAYelBgeUmu6nNr11l1YkkhhTy3WDa3Tgh+vjJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751529;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d6Vi4s4Kipr1PdBuwFhl10TqVaf3OT5oKBP7qTu05G4=;
	b=q7zUSD/RQ+wFQKEi1RbSxunypJ6w3rIoDmsoh/8jFAO69TbvldXgaSydvgKj0Cznb/Il
	 gUnQBNHS4Ym+jdzlGKWXHdgdfdi4CgkvqHYyaUKFCt0clzXI70XxqrvdaMy8SP9qFJwU9
	 dbBheEUrBd2mw6pzDi3/yYC45mTLqi/ccZXedkApuTr5fv9f5dgCQwq+553akt7KMqwFH
	 E2eRVlBFHFOocZO+YAJHYXdIgm5J0CS/4x8hQO8+oPBs3wh/Ox3C1BpfTWZcjyJW0i4IS
	 5JZpnXY3Oa2NM1snIdX3I35FIeUQHJLSxsnlrsvWdZtPH2JtWV/NCvx7muSpHBiw0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpt4SfW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D619606A31D;
	Tue,  8 Dec 2026 17:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpt4SfW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9B81F00936;
	Tue,  8 Dec 2026 17:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751529;
	bh=d6Vi4s4Kipr1PdBuwFhl10TqVaf3OT5oKBP7qTu05G4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Dpt4SfW0e4s2Z/LrGWO2uJ/VzRJdZr+4kqr2Q+CCqWXyf3sa6ncwvIguufLhvLF5M
	 rTekQTezDWw3Zw0V5RUAcHlBq+yP5yL3SAkNJMo1HRzHVQC4zCTgLFXlWpGY3gI8rL
	 5tumHyZYuAoCXNW1BexQl9ofN8aTS6NpXKbLnp+lhiKvMAF51vpaFFFzkp9BGP1JRg
	 L/GrqyHr5Z3xtmlKIbbu1od+GUbLLTpxGRz3j4yflpLUuoqlzaI9CI7So2lnc2GIcF
	 ZGpZOnswu3KmhKp8zbuqU44owPYJPL+rK+0OEZsI3dDVBER7Fnf1eBHUV+03NWEBso
	 yZC8hLOoJwFvw==
Date: Tue, 08 Dec 2026 07:38:48 -1000
Message-ID: <3bc6dac04630403fceea41b26c7b97be@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/12] selftests/cgroup: test cgroup.procs reads across a failed migration
In-Reply-To: <20261204184041.1489976-8-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-8-shakeel.butt@linux.dev>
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
Content-Transfer-Encoding: 7bit

Applied 7 to cgroup/for-7.5.

Thanks.

--
tejun
