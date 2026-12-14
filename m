Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797281742;
	b=oLOdtMH3lOX0ooh5+IcufC2I9Thm0jh9rll66f5dyPmOQEMU9h2xNl/+g6DgD4Z8poHZ
	 Tlyy40/MYcMxCFH9ZBZzkd4TGBI00Gm2oEyg2XayygZjdzZyI6pbVJS7GADqOo2ELB1Eb
	 eT1IHzMAljCKyr6Puow15QwLG0+f+VvuPkM3ARL8SUUXtpowctlfLodiFO7ljy/++iTIK
	 YhwrdV39kl7+F1r+GQXopCm63PiGpSIbMd+3StC9BwlN7L/wiaviJMQn1XUHzQBugdGt1
	 uj/vCSA4wV4OIfAV+wL959PmFDosxKytn18tQKulNlyq2qMkuDMqq6s5MxqQP/6zifA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=FtDsZHcDA6xJJUTykFxTt09HN/ysewwxd2y8yYvpvBw=;
	b=wKuAQYgskt6n8G+7gSKq7BRB/oGKs6yDQdTUQcsbZZk8tsXqT9WV1cVYsnqBE7W0Rtyq
	 vhXfm5JcjQrAcHB8FN0dAvl9glHbzOetgfVinfheWuU3CTz6Wf0ZG0q6mothM0R3YM3uU
	 W2Q+4E8CfQPM00W3I4HfxARb47hJCoSmYlPth3UVkVMHkdpwqQliguYxH8ngLkvEwpI5X
	 Fv2V6kIY+7iROfRDN+cM2vt/Gidw4vc5Y4Cmw0cRzah1EAJ6Fbcm+UBGouT7M8KO8LxFa
	 FzEH1GvOYStqZpY9cJ20G0orM3b97cKNLfr4HTxczme5Zid7o1ajH85/nvKnX1vYugw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=siqMG6kW;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uSIhxoif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71DD606A687
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 20:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71DD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=siqMG6kW;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uSIhxoif
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEEtpv82574220;
	Mon, 14 Dec 2026 20:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=FtDsZHcDA6xJJUTy
	kFxTt09HN/ysewwxd2y8yYvpvBw=; b=siqMG6kWkjYO3ilVXHUkycmxrY/IczEy
	IoLLcXyW4CksZJNKTwLv6ACm3Jz7Vdwt0cdeHrDnajBwCYQmyzHoB8Wkbpniwa4b
	BMZvYbDFjAtny+Kp6YaGvgFkuBCf7phnQVEb8FUgDF7m8jOdRTGjh3ODxpRHoCmy
	PZPWLOLYlvSNeFqrWgFWX30E4jRCPEeOCRTid+I8Lil3t3C2nFjTVs2XbmFiB+DX
	K6j3CEO1fzMWxx+hIJkhcFxTZPaguf2r4obgp5GXm4jTUQsOjG+pZUCN04Rwlg4n
	YQYxyhVaDQmvizielV0m8QJ0yZkmv4j1YzqFLT3Sz8+7J9uWKZI0dA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeuaee4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:53:10 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJIewJ077965;
	Mon, 14 Dec 2026 20:53:10 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jjp52bhp4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 20:53:10 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uYCYiZx89StXkHambrSsyqRfFd3c505lFFLpRVAV1sUqNuY5wfgYheTO15SP+wqgYUrfpKpt13VT70VfkU5gh2P0rC5gnY/OnmzhPM4OzVy4uENKiyEKcmP279SgKEDH63RXDdDqG4MGZ2oNIcw7bXZPWqncmARjkGy4WWwtfs1ESoJye7q8kiNTwIAcWGOkKohyMTYOBa5GTQw4pu05d3z+k/sk9JVXXzbpDNKEyioKE/zw+jYRrtMJ1OQzDsFkpYmlM+HCBwni7SokwbS8/7chj0T44UKxZwBt/+WVqQJbP6DERMH9KUZRpSEwoq3YGCkVXReHOWKwMpxThwY0kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FtDsZHcDA6xJJUTykFxTt09HN/ysewwxd2y8yYvpvBw=;
 b=BL5KSU7kWnTwzoaC9OaA9CMYbUSmhGQraaz+OpcbV8xQ5zP0T1Jq8SU2JWZYmm5xMi8hD1IQE00aRQ3u57hh5DBkCr95C7La3k4XwNpsL/nc7aanX8B+BzFU81mKCoXG9dHnBTW9k8HqtJFYVIVxoHCwPl7SWklNK/CkwRGJS1VJYhsUH94p1OwsbIIj323Q52UEd301mPJ2t0qPj5hoeDMkI/ZcYYq02rEcOQxlO+Y92pbwKMxjVwgDhxCfMmNAtqBawK0AjKvaTwL0Bsad4Wg4n3jWQnJswNTr0TvTStHbZZqdSuisfHK+rDYaNoDsDXLNF1qFGAlEQuJDb+FkvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FtDsZHcDA6xJJUTykFxTt09HN/ysewwxd2y8yYvpvBw=;
 b=uSIhxoif11JqNd1kS4X13RX2+gDLfua0Zhr3zMP9EBWEhaI0QejzHDGGWocrY8ph9r0JPmWiRhP29QQdqvkGBWjOCcufypC0N5jAzcIaIS8XR00PrBVWhqxaHLD7vVRWXhK/J6ckAPgHdxtC1F6Lx0YxusA1NbcUv5je0FI2cjs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by DM6PR10MB4234.namprd10.prod.outlook.com (2603:10b6:5:21f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 20:53:07 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 20:53:07 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH 0/2] cgroup/cpuset: Fix CPU retention during partition teardown
Date: Mon, 14 Dec 2026 21:53:00 +0100
Message-ID: <20261214205302.12083-1-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0333.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::8) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|DM6PR10MB4234:EE_
X-MS-Office365-Filtering-Correlation-Id: f53fdbd1-0f3f-4809-bd8b-08df5a244150
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|10067099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Le8px9U5h2Lxnlu/CJPaU1gEOiS4Cw0jl2shxH6YFiLTEUaSqiZMjmoikJm623tIjlc8Xq1aV1PfReTBjkOK6sYWBkTAE7Hlh9kq3mFVf9kzr4S/JprllSAfRdNOjZ4CeDcsFp9hN70AEGttD8rzyWh4lMOpw2g+GUHFMmRpcha1ZUHCeyFKoJLbYghc05UHIE780Ic/9YNvxcQc81feBfAfBzgPIrwRSKmKniY9QuCPP0O0i39eBonBZbs7ELkZ0cBWB6E90r/iKdnpLGv8okkhjHKTebcQmBHAzSSoBuX7E7aFwOaWtlN8Z1BpdY2DQ7DUTN/QenIiZ+NavQ16CwzcvZZiX9xe2fgfy7OFz1Avzxl/G8Ms8pyW3qKzPhZegkAmKuu38PsZb78DbCmOMMVojsJOmlLlvjooTEHkKll/UuMhUNIopH+Q1fyp8Fs+M1JtmMBtFpOiaB38oigvAuQNMJ+4AYoaren4LWCplYiEVxxa+HjGQ1gbAh5Tfa7ZCTRuI96rje7AuRDJpQZdkentAIzhR+fv+rWqZ+JKICrtnPOdYYFzZua79VaBtPcN9ovJnw/wKQcTkIqaVuGYEZy/s1+moWBDUIeTpbCZsOlXctlRA4vQQ7GsCWTI1J6EZtlBNeQ7O8d87zShVGixeaK5Jz/D6RxDWpPicXrd8AQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?t363PQtWWlecas3o0+eU2hTimvVFU0xJ8VN47c6Q46u//zgOsx02heVuau6b?=
 =?us-ascii?Q?z4X3SDiPYh2YAw3f0ryk5lvlbTawqI9Wqaj+0kvu4v1wEW2NyQLuqrP0XIkq?=
 =?us-ascii?Q?dfSqcWA2j7prNcFZ+CLYkE+Nj5iwVyPzk1OE+wcjyBtpnJGI8R+U6NM0/1uS?=
 =?us-ascii?Q?aCzB39ZxNcKlalQxrwowshOuxGsljeEeEM0GDqKlE0iY3I5BRPLwm4oA6btU?=
 =?us-ascii?Q?mHnvG6P1oGW+6wvs3QmT0kaA/t3WAZEE9JP8ohs5tdu7mqMvR/Ei3288rdkd?=
 =?us-ascii?Q?KtAUYRcu/3najcSR9ZM8SfviPAWttXYyxX76sjz3KJpSKEZlxdtVPPL5Eg+g?=
 =?us-ascii?Q?JxeQTkKT6iJ+VjIF+2edCR5k4LFo9YWl5OgSsrr+nbjhpqvfSSVM0gUQthdd?=
 =?us-ascii?Q?3SIxjTJkR2kswk/NMQMMjj0gLSjTqkRPHfZIEDPcf9MiW8VCFnVFnpTBEwmc?=
 =?us-ascii?Q?AVVEABlZg8DL4Y9GyMr0w3yih3dOb8ruZb2hOAbjWBk+rX2+LTkhaQojos+Z?=
 =?us-ascii?Q?0Ma5iPvIf3xD0wSvl5ncUc/3sMuBOAhM9xxlKagXxXirwcgfLBFOSopZr41Y?=
 =?us-ascii?Q?UfWmTFn8fN1U+K2PotEmend84/jPlr3I8FIr9TluU1eUzSXRrHgDgujvD/nz?=
 =?us-ascii?Q?asfNISEysi1nId3LieG5NuIsMJypxj8FM0GWzxNq10PdhPo0khyxE/j3hGe2?=
 =?us-ascii?Q?eNu4JRJ0C2vNM5j1VW/k2iEnpeacrVC0+VcnF95AqhqbmShYC7dLaKiD0u5Q?=
 =?us-ascii?Q?q0TTUOt1rJN85SFTwjf8fhvRES73aHx7jTI3B3ma9GR1rwatoqfSmGFhwWrQ?=
 =?us-ascii?Q?akh1pYOgxANU7vDiuATI8Xo8NPgM4Z2f53nXcs85xwekiBBgE/9bWCuO//g6?=
 =?us-ascii?Q?08gh/6B7lsBh0NDOFKY9KVwqm1VeA3cvNKJHqLhXukyzjyesAkM+cgF5nbCj?=
 =?us-ascii?Q?A1j6bihEOZOH4FbW942NX7SKzvcfZ48b5Gjx1SXi37E32vzFeqLRs9Cdspfk?=
 =?us-ascii?Q?CAKr2qKNcd1TbvbcmoX83t3kHkuU8SkCgP+IBvdvsP1C9D7wz9wNrjs+FF7V?=
 =?us-ascii?Q?ND25W/rXTDkEGexn1SMyHWmqybYgdh8bgiABdmJ6WnojGo2bIpshkfakwpe1?=
 =?us-ascii?Q?UodfvpcekfxQY45+ZjPQjM6DBqyJd63tWN2iyzBIBUOBiCUGR2fvAuZHFxFi?=
 =?us-ascii?Q?DpLeiDqdZynjKyMchwv+qcuvE8M0BxXHnfIlygzIiCaAQhG6Z+tEplTaXomI?=
 =?us-ascii?Q?SI/LQZ3vS7q0kYUrDIX+pMGPaRpcvn/CFFTwna90LtWwatYvcmpU8V7UPu2U?=
 =?us-ascii?Q?911N8Qo/rXpE00IkMrK5R1rSOPBN08GW6mnOSLYjNoy5OHYL6HW+ddBTcrTu?=
 =?us-ascii?Q?BO6v/X9vhKH4DCaSJUq2o/qUD3j0pdSHsFqisrKmCVY79BwSfk5oxgWGFZC/?=
 =?us-ascii?Q?+rBvXEm+ih405vPADbQ1Mwd8TiiIe83U3PoTfDcR/ekA44cigLOSt1LGSbIl?=
 =?us-ascii?Q?BkPz3gbpolVYh6N9m0L1i1Ugw+axzsDIUmv5/0PHxyFwUIb3YZq983VVYnRi?=
 =?us-ascii?Q?G1SCrdjKKHJzIehuQwxYPO2qFFzyzK9zZGO/vKwWCukHltNhV9jd40Lmwszz?=
 =?us-ascii?Q?QvhcGy78NnSw+1fRWVXS3Ddi6BuYu5cUNEO0Yp1GoMrSDjW+dfIfabODgUAk?=
 =?us-ascii?Q?Pqnxh1Yc7dnflDykBEUegItl9O7MaARRhWugBTwW5RUvGIi4xOtOL9RRoOFd?=
 =?us-ascii?Q?Fo86TlVEnJP5ylo02TUwPeNXGIvimbo=3D?=
X-Exchange-RoutingPolicyChecked:
	VjELDHtVTy5TJuDNCYhSBWj+pWaoURqEzi6O0jNMXvJAgHedcEvvEUf6i7Xn+hyq/OutPO+qK3MenrUOKgmHWHJhhuL3856xkrwWRJLtbu4PsNY8mC2cThOgnMDGRt0ddkNhHn1Pm3FSfbAiIw3py/nMUEHRyBul1pNw46mI4dGUKQJDavt2ng720at1ZjGkbcTXEmDgD4ADNcB3IhVsBFg8640PEG0NahumPXu6LB4zUjjs6XT8uBXxCH0Vl+53E5jUrlLoaE2A6WFiaiAIHoFUUbEv949lOCuIhS/YcKhcyGSAAmxC4E/BoU2SMRh3ZVUc9yA18ZhTKdcZGWlrDw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rZi1Kjm61Ken0vxLMZGYqDZgTA8u/v8tIY9xxK4zV/iBt1M4P2X8GWtk8C1lcjB0CepKKXyMBc1VQWpgoan7BQaOu67/y/8gTidB75hoVFiZBWgSENHfHZwWP9zrOyIwtBTv5TLX81T1aCNNchRWpYga6p6cku+B4kL0iLA4wPMe/UCwCMs1W9cNnk7vC6nHRK9cfcNn+lFK0n9wm9dEi8nrI1gTKzB3IQGla5NryNCcpBPkvAtNVQfVpZ/gaitV/+SD//Y/tyqvuWn5xda6b69E7rBftq2/HJZqE1KxVd4etqYRrJAYamqNHrXCbmEjdN62kuiK//MkUxAfGmJPXV+49gKjmKaJGl3/TU6EIFrGAfkFdwDIOEzbRWqBgYK+CJoMtx4b8MTvVbdY1lPBQT6q3fBdml/Ei+rn7WE9rCpX8htvlAeJhnj8Z/v3gNGKsQSQN1KuLovz0kz1c1sF4IVLyI9wWOZ6qgz3FVmE1Y2DVeUUCviHH4NMFXu6BIHVnfovAwiaM+WuQoRgx8ou5m5LNVSnCb5Cx/26lekZntib4OKXUvsjwBAKhGi7fBzvts3etLfpgxB2pRoiTzgOrtND7fsIeqqDe1zvsDEv3Hg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f53fdbd1-0f3f-4809-bd8b-08df5a244150
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:53:07.3731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lG8IA+KQG4YzAdABc9NzZhRob2JVyxdbqcV7mA5csjogd9hc+leYdwjfGbEdpZTdtv243qyiGxSOP+bSISr+hnzU4F93bms8zeWTz3g7RkA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4234
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 bulkscore=0 malwarescore=0 adultscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140083
X-Proofpoint-GUID: uyfmmHf9s7xAyq-1Nqt0OmpS7OUQQWEL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX2g7p/ETzX/90
 ZkSqYFTnmZDikcCs2N5E8+bjy1bfBhAHPN9D77q2oL8Qdo09haX4vKATmBxSxDLCD4t67lAuMww
 Gf+J78Bhs8785wGan+oS5EJ0yFOmuPuB6uGByZpxwYP+nRuU9cU6
X-Proofpoint-ORIG-GUID: uyfmmHf9s7xAyq-1Nqt0OmpS7OUQQWEL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX/FwEj+q/SYl7
 C3pke2yvj3VvPH6JtYt71u/5COQ+9ck5Bi+Q41FgsNVhobR/wJII/saa+gK3wwAjwHa0MiZz1ex
 xPhljVV0StJnTnLW83KVCzmu4WwYvneEVftV7RF4r4AC+biy7vC8MuAA7xGBYba83q4Cf4WRLGk
 UhC6ec1IV7VB4Hj8piiAcDO+FqOQSau2wu97+QMN873waC1uEt2/kDi0JfVS/EUzBiZh7g52+Fw
 4Y4qLTc59bAiNWB/daCrTswSgag0nPWz9v253qHAl2Nd+YbhaqTa9FXqt38S+zRim7s5/0K4jFJ
 jUhEny4EsazXLNeVU7skQXN18Abrx57pfvfJ5LXZ/KPyX/L4yBddjcSZa7yDYjRXSa7zQSTWAlV
 cnFeDjo8If0X9mbV+oFQbIeD6OX/HLRiEf6lwjtR9Mm4XRBTtifrs0BCKrOhVy8OxwU/JKhhN9T
 0FZ6m+fZ8rqvMROnVew==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b205736 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=stTDU7kVF4uolUSzXiYA:9
 a=WmVTiCyuxqgg3mnwYu6p:22

From: Gregory Herrero <gregory.herrero@oracle.com>

These two patches fix cases where removing a cpuset partition leaves
its CPUs reserved after rmdir() returns.

The first patch removes the scratch-mask allocation from partition
reset. A failslab test showed that failure of the first allocation
could leave a CPU out of the parent's effective mask after removal.

The second patch serializes partition reset with concurrent writes of
cpuset.cpus.partition. It sets CSS_DYING before releasing cpuset_mutex
so a late write cannot recreate the partition after teardown.

The writer fix was tested in a four-vCPU Linux v7.4-rc7 guest with the
allocation fix applied. With a test-only delay between the kill callback
and the core's CSS_DYING assignment, the baseline retained a CPU on the
first iteration. The fixed kernel passed 100 cycles in each of root and
isolated mode with that delay, and 2,000 cycles in each mode at normal
kernel timing.

OpenAI Codex assisted with analysis, patch and changelog drafting, and
the failslab and writer-race tests.

Gregory Herrero (2):
  cgroup/cpuset: Avoid allocating masks during partition teardown
  cgroup/cpuset: Serialize partition reset against writers

 kernel/cgroup/cgroup.c |  4 +---
 kernel/cgroup/cpuset.c | 23 +++++++++++++++++++----
 2 files changed, 20 insertions(+), 7 deletions(-)


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.56.1

