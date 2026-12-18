Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623153;
	b=0VZ7yiHLCOLJZW+ZYWvwKreCjmZ070h+GtQtSquFKV0CJCC43R/nm03IOElBvzrdJ6NV
	 lxfJSL5vyPXhAMUAnZm3/l79xtmJaydsiJTIZYjOPJmb5Zy05VSlLINcN7pgjwmd+0LcV
	 vhv0IfULjWFSrylY5uWnghpqqTsrwiB5/biEJG24LFXIL5WpNhjJRXiP6mLBf0LRfYFx2
	 AVZHRYw0+LuYz9J4/P0KimDGngYHNRsj8HQBRSUXSBOOHFeERoPdTQLVm821q326vS6vf
	 tQ9EtJkRmNc5MQcrY0cLzy0yuDLBGe1WkjVLcNISXqfj7m68cirCevxyI8kcf4uIxLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=iAbDLnNR2j4S4VF495+w0aRMqc2plkZYl0/h+41J+yk=;
	b=TARAmY8bAsoN4KngLM38lNSbKjzajueOzZmKQbqjF+xT3HaZFej+NC0lVubWmZwbXw+k
	 ZKXsyOR1sXzP5xFd/OyjM3bQluQPHfT+plpCfj/5At3kr3SW0Hgf2qccesxyoQ2Kzz/e9
	 XRLTQNtNUKxPvJSnlLcLB7EkpYzRM8pPZgkuJQ+qCj8DT1gnRqkkXBwjeZeTCbvuNTkvB
	 ugS0hSVvZwuU4w8Lg3HHW3FumwSslBcd2oVOZvI9hek6oPKM7QWnsZF6GCa9C3xeQH5q6
	 GlgXaqsScYAkw8NekXunqrmPckX96K6+O2ZYRSrzyN8nXfhRojjUFoY3NTzOy88rHhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Ux0fiuKM;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=tQjHP+ZJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01441606A32D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 19:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01441606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Ux0fiuKM;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=tQjHP+ZJ
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBqVnZ3909099;
	Fri, 18 Dec 2026 19:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=iAbDLnNR2j4S4VF495+w0aRMqc2plkZYl0/h+41J+yk=; b=
	Ux0fiuKMxVPZDSB91LB0IaGFbwtX2rU9YxXAEUcusJbiBfOoEKzdPlHBmBVC84Ip
	mVaYUDlm8srAuBlRyPy489hhMse/qpD7ZWCiuTUYRicGlO2wwGq2SC21L/iM0EDD
	s80uofL6hO2jHd1evHbRtdda/C1Xb2AnqhOV1epd464dRrioAD6b5sC9pJamy+/p
	7L6iyxcQO8S2HsU42zJD9J1wx3fVJ7E+INLPHx8HL2lQMYJ44hmLM4n1xYbWIuvM
	mOAvKc5WxoNefV/Vcua1VkXuZRoiOauzSqiSSGdjLL58YSyw17cM0jJGNWKh69sS
	rN1eoj5onCFeGg/701pGQg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeujp4y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 19:45:38 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJPsbX473973;
	Fri, 18 Dec 2026 19:45:38 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012004.outbound.protection.outlook.com [40.93.195.4])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jnaq38ydn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 19:45:38 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sRNUgTfQc9VYYstRYWxjhiGU0ScglKN8LDhPFjNYTqduyoogxyFGhPuyvdZPnFPQUC0CDa/tcJYuk100Rqr5Q2NmxmV3g+b69xSqRs6h6s/xxLVO2v7gDz9vIJSkqT5ztBVTX24SkVoWnbiZYBroHzjkocFRsTbX5FoDpQTM1XA5PhBU4A+LIr3bG4QPSxhbCqKKZx2xKBWDQDTB+p1Ot53AFrLYrzjgvGeqDhPZDiIYbopGlJE8ksd8xECpX9VyJ/ddEEkFgif/Zs3YLZL1BjaypmsTdoIzN8LpJ0Pn/rxgQ4zldS+sw2ABwAd/WD0K7+AoE24o8TnfW/5nLFdxGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iAbDLnNR2j4S4VF495+w0aRMqc2plkZYl0/h+41J+yk=;
 b=Hgi+AHunIfh5k0X7Ol4AOK+pGoZ0L6Ao85OS9iyurjfsYq8qgvfIo/cfzgrV/6tQ0EROZOM0fHV8wVSF2v8+XFSWgfSbDa/d4TjVq+XIn543OlNCUCC9enrYYR0HV7rgbEOi5fg8ZPEvQT0tbpJYokfZUjBDXkHC7a7oXuTT8r354TroWWNz0uCMxiwAJ8oh/IOja7IHzcD+IoaXFufl7R8TL1gwjFvpUuE0b0fJ3S9Q1C5D9RteCMAHrhZ4hezA6okMbG5Fr9ME4yEmVobd5xvBiiCS6826/IK3EgZoJq1uzz3UWG/ny4fEkS9hrhI6P35waf/D1aXU4Q80UmsD2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iAbDLnNR2j4S4VF495+w0aRMqc2plkZYl0/h+41J+yk=;
 b=tQjHP+ZJ7WD2F1Fgt9gcEiKPRMdIOdH8rqvs6EUG5Qac9r6ihA4Sdli7qKJLEgIwcF6CTnAXq877MDcVag4EK+ZFPq06h//Uv+hjNueDu1d9OkVjLb0tS0gz/soqS4p5T8MsxomBR94H9r/PyWDyJe2ZKJm1z8zRDWS0/zoW2Ok=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by PH0PR10MB5871.namprd10.prod.outlook.com (2603:10b6:510:149::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:45:32 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:45:31 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v4 0/2] cgroup/cpuset: Fix CPU retention during partition teardown
Date: Fri, 18 Dec 2026 20:45:22 +0100
Message-ID: <cover.1797622375.git.gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797540207.git.gregory.herrero@oracle.com>
References: <cover.1797540207.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0003.namprd10.prod.outlook.com
 (2603:10b6:a03:255::8) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|PH0PR10MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: af9049d5-fd4b-4d00-9076-08df5d3f79ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261021123027099003|261028144727099003|261022075727099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|261022113327099003|56012099006|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	q9jtZZNDg8Xb/4ozqFmwf1zqXQkr26R4zJA8PEbJ/T7jmPiz0++Yasl63Bsyz8j2qW7WCQJ5R+LxMOJWjOEBhkPuIZkgTOX9tJEl6AL6143o4wwBAd0CcXsR8DFiFSGIY//edhoy0EWejj2kKhMOo6iqIum/8E5CWSwVj/Hmb1hjkTrVtfMhE1JLl4Jd87a2YyKlsIn+hCqJGnjziq2nONOAeSHSSmOooS/EeAXWyKIrF9TbdBvBBecpYwGO7vjmq74yVXtCCQoRn8CX6MgufD5UVuuRuijs94YsHDWrvCTPfZ0x5VjsJGJoOHtna46GfLpkgAMU9zpepVN/i7i2InBLUwuiUb/lZP/lTnQYoJG4+tFfckZfFArE7Y4U3F1HUdO9oCOOTpvcezwVfblo45+fzhXDFdIEdhJJWi1qy2Nx9a2J1qpdZ2C8x/2ftpAMAIgOBUSWGLYLhQmKOVZHS0oTZI5MyqY5OUss0wxUwnJuQ+lU0NIVP/cFZI6tgV8KaKKb4eRkn/ZeS6XAB/fVs3v06HomOzIKi4v8mAo4T9NuXiLiHHlhBbJAIMcMKtjmKcyNEm1lJq4ef3DmZbx+vq2Rwr/9Z9gaPhx4yGn5pLsj4jloyBd2pzPYlMzHvtPu
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261021123027099003)(261028144727099003)(261022075727099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022113327099003)(56012099006)(261009223027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+gq4ZtLAKE4J7652H3Ww44x5R/JDZ1xfkfYOGih7cjvpgp7gadlepygiCe9L?=
 =?us-ascii?Q?DA1zQ1rzF50u96rxjYBJD3zU3s8eZZZOq17wWTru+SRxfHjxlN4OkFhlkwzR?=
 =?us-ascii?Q?8WtXSLEMHMT5sGqZhGCzsZ1SdDOS7zj9u9aVzMotq2f7LELhXM8zTAP7OHHq?=
 =?us-ascii?Q?8vP2+ll1pCURfLxZT4FZukfBrbvQurcpcxboyzZDaXi9NiBPwDg67vj82Vhx?=
 =?us-ascii?Q?Icg810Gu+Fegi0TpNyYp3h1Z9C0o+3ejJhGIYaSH8rel8EytbELYbp9xdRY0?=
 =?us-ascii?Q?vyvFQTZOPQ5FzhQngREDaFYyKRCfAvx9gvaaygcGvdEqJNy/ffjDZF3MFdvP?=
 =?us-ascii?Q?utI99cCJ3hKxQpopU8YjmWd/jCpj4V2vGUXl64KVRIHD4mwGxgkHLmxasuvo?=
 =?us-ascii?Q?RnA6fGqJyaU8ITAvIKszcM3kjWc3VTWKAI4r2Ml66yeUiolQgUpXN9eC5bxm?=
 =?us-ascii?Q?NfQO7DgfFQTLoa+Dr+y6gTxoWAEO3Jtad/KyHlMyaWQvy4eieHyP9KjaXAHB?=
 =?us-ascii?Q?rQ2XJIxtyvyHhm48IV0SK8yGtGEKwL6eJmGsrqzEqXpaBdDCOv7uyQ2a3e6Z?=
 =?us-ascii?Q?ojproEhTneVaN7iTLWNU+PbaYMM2eIBLD2X8225KljwnrUMgyPbFt9isP6tz?=
 =?us-ascii?Q?q23dAdot4MPWrVP8JdEF4TWyEeA7FVBLeFQDK+Ve3AR+JdzVBzuC6WzX3Azc?=
 =?us-ascii?Q?HCcq5ZtKPKIORtgNHis++PJExQTlJ4esENyWERnFGHL1dG9gGVzgXYkY9XIo?=
 =?us-ascii?Q?XyDwKt1TV3wRxVTcO9hoeXgDpcfYYjwnq+BrXnokk1+TH4CuYGRC2Uxi1Nku?=
 =?us-ascii?Q?MSPfu48r1kVxD3LqsX5Z8WdAcjJzLDI3LaWPgM7KqWpo/4xBRqWykIXE2DSG?=
 =?us-ascii?Q?fwiAFLIUuIqCADmNn6r75DWWENX8z3y2wOT/kf6SRDV5PMSr8oT7OD07Su5I?=
 =?us-ascii?Q?kcranM0osrUgekQagZkM/vUvct6rfGukLQ5/MwLsbrliWolaUES1IS/mNIMs?=
 =?us-ascii?Q?3TzZI5QrTPAmV0tPHQqzXkpWqBdU3cB6S72XCoyAvPGqvP2cW3SWfnSNzdsf?=
 =?us-ascii?Q?GlNvsx1jVpcJPracUfBu2b/NybYSjeKJn7/KXzQRevHnro0EZX6YXNMjRXmZ?=
 =?us-ascii?Q?67QSKtchQB9wRPjSksEZNL4LSgbsm+otQIlMR247e7A0oBZKaK5zRPrnUHm6?=
 =?us-ascii?Q?6KiYlaEe/U8UmLMiKDGOGP/Xr8ttVS4ifYB+mc/dgrptKNL8owqFSJ5jgHMK?=
 =?us-ascii?Q?+Ml+vxL1HWJC9jIXiZ0+WO/1V2DZyHFz/jdZNZZxkQ7sJnKh+xUqV2HoP2C1?=
 =?us-ascii?Q?yUa/f0GZff1BWHRiobQyOBY3vtYce6ZMYGOVfFoQvjGm0kvAmgFS7Uz1mYbh?=
 =?us-ascii?Q?ucwpmhxkk4ZR3wgQqQXve4pG8JC+yei9rPW9Br7cBhqSC1Fbtb2rS4pHw6dz?=
 =?us-ascii?Q?jD3WUqqeyValwU1pu3Yb+yL0BTuygxGkLGcIX6SDR9sUseztjRRsbmAcEgD7?=
 =?us-ascii?Q?WklteLqCJEuVjXrJoVYVnEpMmSEYADkQMd7JVYhTT5FMQoHTCaXT9iR6ULoe?=
 =?us-ascii?Q?CxJvEz8vpXMmnSJir1eCqG80eIWhNxZaaFGFw6FyifQmTeKrzQp3ppvpsbqq?=
 =?us-ascii?Q?9uhHat23TbdRv18MYFWy5qz26p11xlM12xtnUq6AgwQsupGN/KwwetZ/XBzc?=
 =?us-ascii?Q?6L4ZT2VUMS0R90pIzDV0mHKwFPMSc4TAOYgOGbHlu2v7HSp9n9FtJ75Qpl2K?=
 =?us-ascii?Q?cDEgu1WAVa3rVhrC0o3pJ2w59KHkKjE=3D?=
X-Exchange-RoutingPolicyChecked:
	dKKwyuHxYvbDc69FvILQ0ylEa+tzdYmutfaMbXGiq8cnTL51VK3BkWpLASV65fvoar3vOFOYetCUXZ7ENBuk1jC2M3G1lcHzSpx0818KVHMIphwLi/OSlODRDEVkqmMuuSOOVtGrR5pF4jlZ6gfkvdu8LjRoOv4Gasikb+7CStcZZoniKOWBEBAl0jxM7S5DZ1ckXrgF+zMJEIrMe680GhDuqHxhIpVvyOSnRQFxcq5VG+JJSmib7Lzwr+I7VIIkXZHZSaNUgT2ff/g43+VXhsadMT2Z5FRMg9IF+fDqvqglN9EXGQFp6fwPhEyJboCZ+KbChWcLAhzfCnycF2MEjw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DoqncQ37AsDHtlFCZn6AcX9gMxDUjBJl3WutfGp81bb8XQT76MjfNQv/b1lHBzCSXlVgfj4R2GaGKZD8JjXSnb9bMnQvGiQPPmgH+7/H2VrJK/qcce5XYStKJaegcB1VgEuExMQBsIguDCQHYTxMVsGCCPZKSXX+XFYMTRUWkMTpMHNsU3DGJckamP0bUHBxlHFCCiUFRlBAKJfyZNIXuSJmLhMiMH7oQH4IYvYVCNJutAjsGPGEHyRjg0UDzdMvEtwLX1sNkL2fmEFGUf9m0Sur0/NzVIF0OleZRLHTti7dsFLxLErA4eJwNjQDKUA9hI3g8uJrx2batT5jKicVgWuqngDLuFRXdwqzULtWhMKdQwIh0GOjRbTAnpgMCBvHlztugLWwgW+2AABHrN7iX5NXipm3eX//67w19ajnSLlDU3BFUnm5yyBFLulcVkQj1mruEBXwXm5kK2fBjCh/WAeA71igcLCqojXOvv9aizc6l6S9vcdVb0Wm9kBk77pGPzGh/HJWZhF2YFVOAaEh1UlCXqPuLrUs4v4uPQwzBKpNg2L9k9RDwP2oy0vtHae2hzGi4Afp0tAxPcXSK3uxpK7pW5COblZEbejy8TX7Y80=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af9049d5-fd4b-4d00-9076-08df5d3f79ab
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:45:31.7099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H07wP2wHAK3fDhKv0vGS4+i+TowYLkaDxIHIBI0zG2p16buhTbtjpZYXkEfWcAliOV43AzOPLSXxppPKhOP7nZgcSZIWVOliegKuOujex40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5871
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 spamscore=0
 phishscore=0 mlxscore=0 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180078
X-Proofpoint-GUID: OrOiljoH9Ewfs8BIbCBL6BN-RDf1HC8u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX65/FYfi3q6mX
 izpMaTJiwIFwoSYQ/OVYfcUwPvMHNJyHRQwCrrPkWScRap32nlpiNo/U+pgz9tgDt5FplbUbMgc
 4f3UJNGoCLIfUtDoqQHRWzw35iVwUfeR82p/OwiiPc+NGFFbCrEe
X-Proofpoint-ORIG-GUID: OrOiljoH9Ewfs8BIbCBL6BN-RDf1HC8u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfXyMlqyaXfRG6V
 1Ax5LG8ORAccxu+P2iu5gZ4wJHleL6hxU755l4Jvhbw8+ZX7vNMJIIDNBrA016pbxNX3zkNJneM
 dkFOlhm4tKLNmHZjAAALtpldyKoWa/Gd2I9dSwbm0OcY7UAOdak/fipcFIaXFwj+yu6z8sK/+SU
 qHSldR9SnNw494tFqCijn6eIwAsdPLTOrcj82BOR3NJJMFELYFdTRg6LWuk2kO/XtX9RzpXTwmX
 3lGhn/RKP2/m9xI5iCvCCBw3l7SXmE4NhWU43rtXN1t7QuFoQa2sCTNFO9veVuX0IULAXdeQHUe
 qBKmKM5RavTdkND8E7AzW+RUd8sIYMQ6PJwSsXGNHVtwJJCnZwCXexsMT2a1d74+33+K23LiSif
 Sh0h7/wql7jCnO9QTFFm6bprUDW9wTsWMUw7bzgyn8l8ZM3S1CPFzXD6oLPNtMYuS2aI+bOvVf7
 B8c0950sO/7CrJYf1UCzsiMF3uBd8QIv3Ig/+l3s=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b258d62 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=EXN6l42dw3oRQ4p-J_0A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12091

From: Gregory Herrero <gregory.herrero@oracle.com>

Removing a cpuset partition can leave its CPUs reserved after rmdir()
returns. This series fixes two ways that can happen.

The first patch preallocates the scratch masks needed to reset a
partition. With failslab targeting the first scratch allocation,
the parent's effective mask could still exclude the removed
partition's CPUs.

The second patch prevents a concurrent write to cpuset.cpus.partition
from promoting the cpuset back to a partition root after the reset.
It records teardown under cpuset_mutex and rechecks the cpuset's
state under that mutex during hotplug.

Changes in v4
- Use lockdep_assert_cpuset_lock_held() in update_prstate(), as
  suggested by Ridong Chen.
- Separate CS_DYING from the user-configurable flags and document
  when cpuset sets it.

Changes in v3
- Use BUG_ON() for alloc_tmpmasks() in cpuset_init() to match the
  surrounding allocations, as requested by Waiman Long.
- Added Waiman Long's Reviewed-by tag to patch 2.

Changes in v2
- Allocate the scratch masks in cpuset_init() using alloc_tmpmasks().
- Change update_prstate() to return void.
- Track teardown with a cpuset-private CS_DYING bit and recheck
  online state under cpuset_mutex during hotplug.

I tested v4 in four-vCPU x86-64 guests. With both inline and
off-stack cpumasks, racing writes against rmdir() passed 2,000
iterations each for root and isolated partitions. The parent
regained its CPUs after every removal. The off-stack build also
passed 200 iterations of each type while a separate CPU was
offlined and onlined 407 times.

In v2 testing, a 5 ms delay after the kill callback widened the race
window. With only the allocation fix, the first iteration left a CPU
reserved. With both patches, the test passed 100 iterations each
for root and isolated partitions.

OpenAI Codex assisted with analysis, patch and changelog drafting,
and the failslab and race tests. V2 incorporated feedback from
Sashiko's review of v1.

Previous versions

https://lore.kernel.org/cgroups/cover.1797540207.git.gregory.herrero@oracle.com/
https://lore.kernel.org/cgroups/cover.1797322208.git.gregory.herrero@oracle.com/
https://lore.kernel.org/cgroups/20261214205302.12083-1-gregory.herrero@oracle.com/

Gregory Herrero (2):
  cgroup/cpuset: Avoid allocating masks during partition teardown
  cgroup/cpuset: Serialize partition reset against writers

 kernel/cgroup/cpuset-internal.h |  5 +++-
 kernel/cgroup/cpuset.c          | 47 ++++++++++++++++++++-------------
 2 files changed, 33 insertions(+), 19 deletions(-)


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.56.1

