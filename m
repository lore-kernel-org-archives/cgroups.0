Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865949;
	b=DqIz9A9ewbx4VH0vKi08AfONRV2r/v/vgi4s6gOw2xjr4qE053+xAOH9QnkmbpIT5lhK
	 cdDztHNq2+tRDL6NJD+a0mhkwTYicwTnq3HHOyUvrMnF1T0i/BWI7n5fJv/0A3eeiRKZT
	 ZkEopI9fNU0otQjN5tF0ILKtzjhhyejK9kP0oFPpXa7XAqjG6kLYlu1RwGMSudPmXwusr
	 a7gjxbThFPhUDLoRM/JeAiaaANjPtU/F3vFTtKYekv5UNHeJtkk56JpHDdYyGBT09IrNg
	 j9FJH6BPPLG5/lE6PsnBYwYC6RpxCLzyxKJA9NOWnCS+ZEYMsxrO/WN7PNDWAIWmtuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uFgq2axWSLR1TgTyJabFJAYPV84rFLHBxvKP6hj9HbU=;
	b=pkMWKx9Qs70enxai2T+/TI6pEZOtkYA3qz8fjQvIBumHSERgNide6V28u7tTXczLmH8/
	 FEF49jSI9gztv335rhmbMa2wvr/OuCfk7EdLuOCpy82ZpVOAjWETNkZtXWG/h+NUNmg50
	 nWsZcmJNKKX1yHjTqAyKy9yPAmweW5X+byxeIdDHZx+5Tgm2CF80iDBStpTAdlfzPvsnK
	 koUqyQJx3L6dUzfVG2WGsWJBmKU/nQ+czIj55MAPNhcTAQ7zP3hnAmwtmUQ+MsB2gTVTm
	 MEiFYv4Hs092eqoJVj3I4HseMWoUENIIMA8yfql2vfjWaIOO8X/m6Y2fh/NOlRCC/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9iWs9+g;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C8606A31D
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 01:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9iWs9+g
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wQvPgksd9Fd7uKwaED8yznbn0LBF09VHdbDM6Zg/9H8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865946; v=1; x=1797470746;
 b=g9iWs9+gXBqXbJnljceQvX3gCW+aGWu3829EwqYc05ffNpF85L5VSNo4SxR1i3XLKfxfBX5a
 8dwWBm0hgypGGZtE3xwDioelYFc27lMsnBQfoP7I/tH2INYtlAo6oylRMxA7aoMM+PNPmKWSypE
 0e6A3pJh7VIViA6LCDOYCkDo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1366833c910e53e4;
	Thu, 10 Dec 2026 01:25:46 +0000
X-Mizu-Trace-ID: 1366833c910e53e4
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Date: Thu, 10 Dec 2026 09:25:31 +0800
Message-Id: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA20g0jrVcSFxj81Ip2STEUov
 bujLr/FeysF3BB0bFZyvCwsTxXdriG5X6YRbLdqSm06dKntWbNz4KkFUYJl9LzMDBkgstehV1B
 NZ4fa+7c9nf+O5fqAlO+Ltu0DItLRe3gAAAA=
X-Change-ID: 20261208-for-selftests-cgroup-ec9ecc4f98fe
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1094;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=wQvPgksd9Fd7uKwaED8yznbn0LBF09VHdbDM6Zg/9H8=;
 b=HKPeXOh3KoV4UqSUun/mrJZOEKPdUB0PIil5Afyjjse86v+Xd2p61k6pmxqlSMztvFjatHXKA
 LN3mR0lp79uAa/q+mG4kO2zaAxlytLopdqnRNaBzVEVEUezICp9DCMX
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.

Patches:
1/4 keep the 50M charge comparisons signed
2/4 stop sending uninitialized stack memory from tcp_server()
3/4 fail when the initial memory.current read fails
4/4 report failure when socket() fails in tcp_client()

---
Hongfu Li (4):
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()

 tools/testing/selftests/cgroup/test_memcontrol.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d
change-id: 20261208-for-selftests-cgroup-ec9ecc4f98fe

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

