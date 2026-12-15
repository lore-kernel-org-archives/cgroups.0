Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322338;
	b=Y0h06OBK3F2X1PywESVn2nk/t29giNIQvuDc5/tjeGvgB3SJNtpJ7GFL63f9PMUpuXdB
	 7xpO/NhbzOGDTVpEkMp/zUHRvIDQPydrOzOmBdEvNFjB27FdcTTD6t4C4zhiklIIAl1FS
	 sdfzP3Xsy+mz59tE1WISDQxAn6dfWOuD74CfT/5NI1fbLBbX2neogee7JKcmcXE+OD+w1
	 SCNfWZzUbyjkBBov8JtSGn1jmA5moqp7PFjFNIsgxdM63mZBJ0yHFiLw9q2PTFaC8ZaU9
	 r/0dLSQsZwZA6zfLSQdDkn3MwcH7aBU47pNruJD3+yqzJscVOwcGRfyopjITqQ5nsAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322338;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=YcW0I0jsKzj4XfN/6TIJs3OUSFX5TcOYhguxC21E3Os=;
	b=XY42kVfwNj9sAMLgCZrrXX9qeljWZu6wv+dprZ+RsWXR36fx/Lo+Vve8tFUCkE0/lEV7
	 NaiHN633gRhAtd3W9jAijk189K4U4bRRXWFmSCuc/bkkVLQgytNmSfJ7D9yMPEHSMApmj
	 01cuY8zrgV7e2A+oUZLyjxw+KFQsktCF+6rtABhEB82T8S6ntXU61fvX6/FbO9R5cX0Of
	 8ywfnvM8WCgsrWechoPsNZ95kSPCMZLexSj1T1vEjtABxyKxua1a52DHvkm8v7xhWKAtR
	 iXot6MIeQM1xfiOgHBJWL0tiJ6AZs6jL7sx6113WYK7isI7+amPoh9UzsKE0kuUX4nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=qjEazc7C;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=C8jt3+JZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548AD606A31F
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 08:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=qjEazc7C;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=C8jt3+JZ
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3tZU8383117;
	Tue, 15 Dec 2026 08:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=YcW0I0jsKzj4XfN/6TIJs3OUSFX5TcOYhguxC21E3Os=; b=
	qjEazc7CzEKxyuBzWZ0oS+uid1YXyc6ZY9F66BiGjPBTrixT+bYXjekbGNX5WO9d
	zyFpLvBV+31sV0bwbbJBfXF8/Ux3mKIWnf++MgdEqPeWegtunCgCL+Wi7eXcMGSQ
	U4tRvlaYpPZm0hT0xKqG4eAbOHaLdywPZVK5UuUK0M/APoY3jEdLRC9wid++Vo2I
	xbOxdwEiNNRVvrYcZXeEoh34PrZ8Znmtjt55iXTTOl5GrnSx1ZKzXlZmR2adqRZn
	rR6sOkwnqZAG1HUZDEU1m+n6jK5vkJKdSAYR9iTM635dVj+7c0Ubs3FWRaiqKVXk
	wIY8B0zLk/2bzVrfZV8T4w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyet3etu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:12:00 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF78FLD1786297;
	Tue, 15 Dec 2026 08:11:59 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013025.outbound.protection.outlook.com [40.93.201.25])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jk0w71std-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 08:11:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abkbdG+0qcwbYCI25sUdYQjatGak3EI9/Nk0M5p1yB2bc2jzLuHbYf+ZYXV6/fMdrH626i4LjubTblqt9SMwZHb79ooHXOHzOU0ZvWeUvqODUYVlnAk2LRqYfvRsbCJVSbJND8S41q7kBQAKxBPqOdTbAlWw8aliFuJtMeMi1bCaQRuFOVxc41FSsN5hgwE9S0mKvRpgm9eMVe2f8TmI+2KlF8bPlUa+NCyw3/LfQYJ98meSn6ymwRQAe+Qp4wRjl4RDCrJ+KMANL0z7NKPwR2/M3bsuRcbmptatD4e+wTP4lgpQhiBb5XZ3Pjts+SFTFqmMWZgvGLQvnl86hJ2E9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YcW0I0jsKzj4XfN/6TIJs3OUSFX5TcOYhguxC21E3Os=;
 b=SU4J/NZd/CAX1cALEiT4l7ldN9sX93s1Vp92OpaICK/MFHUsnBRRje7r4e4aOV7bXRORykp+5ylygEPvL9nroCq7QgxDd+4ErjvUqYhqPQSNVxJhJVWyNalY3474UPw1dj2oug9wBKZgJRXX1VWAEzc4cB2AL0vbqfP1KdeKApRKdxaqYLU+fA7j5eX04NIdpzwmuJbLURk4ff+VMWNtiEeTiX7QprPwnN3ffK6BiaBGjAKHvo+ZG0DP/ZGkggcMbFhUlTYuNc7jrahORl2p/yeORZfVzChTmAkAv/RBlttlYkdxiZU7x+krGL/Nr7GWf/rR3mK4WwcAc6Mtf70AQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YcW0I0jsKzj4XfN/6TIJs3OUSFX5TcOYhguxC21E3Os=;
 b=C8jt3+JZeKwC0/yQhK3Z3BLysMMafLhkaapiPE0U+AA4wgSe07SIvEyBb42vMhHEcExk4g2TlwaWsWP7Y9k9j+v2Xmx/Xp+FgNMmNa6M5CqWXC/+asxvfoGkGhJylb48FHS86wNcdmPR3QIjHW2F165p0fFtQgWrqzVO4ATo0qU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB441089.namprd10.prod.outlook.com (2603:10b6:208:712::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:11:57 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Tue, 15 Dec 2026
 08:11:56 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v2 0/2] cgroup/cpuset: Fix CPU retention during partition teardown
Date: Tue, 15 Dec 2026 09:11:44 +0100
Message-ID: <cover.1797322208.git.gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214205302.12083-1-gregory.herrero@oracle.com>
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0104.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::8) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|IA3PR10MB441089:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cb2f331-78f5-4982-4407-08df5a8315e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|18002099003|22082099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kc8FElmgsoZPtNZPU/jUCaMLXkX5hmYM5IdmoMjCBcEx7mvVf80x2XJPJ9NLNAkHBEI9L88+Ulhdp9YGqcAJOtzO/U0Yw4xz5TkVXc/m0vx/UBLWhCNb9bHxyfb6JJs8fs2TkGbUh9H+Amz94/MVdJ90WdklSGFsTT/jtYtR8+o2Z0295Ch16mRFG4SO8dimpQ5kEe3wx917UlJ73hgnbmpb2dSJMTKhV9uhKjj6XJxk0meCUPWKPaZhCHRZGySMPnOlBTQN98Is2WY7MgYAGfc2XAWc5FUztMdejR3mgYQIsE8BL0UNo22jRDhYIWaYmnBrKPLcQCRlP8AnQZ8oxchF8R8pU/xTjlJR7sOWTyqNnxqaJCOPoo/MTz3MshrbjOvHlZOjLP6Dg95KcCnqayIhapwL4hwuhue+vWzLBnZkvcBFwlMXjXJZinib+3V/sZDBg1gBxNMGD4/NEqtDbFgwnbxfDYsrPx9FNcF6ED/GeSoquuftPeaZqNO6Nvehvq2wx3HTPP0DeaFMP+1Vl3Mk1SmxBnIsBMEeL+Q3do7eU9ujsq3IHmERxwcnQ43UPJ4VsMLpkvC8jWLoLz2o9o/gT/eg+VZkpWeZRrGmYNh3Q+GHCGOcEn+yDrhIVYS0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(18002099003)(22082099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mg4wD9NTn61RxRxjm5+ugDmyzoennALa0ilKWNgR6ocmjuEvIZrL/FrJj/c1?=
 =?us-ascii?Q?4vtwfG+dIHsspgOr1pUCxF7aSmY6pMfrMx1+PF4bEnlDiRv5EnzyRejrrWcr?=
 =?us-ascii?Q?U5E/nU+IBMQ3+x1B9NqbJzQ5agK7qmJyK8B30A744p3kd4pUf2EkLL8142SB?=
 =?us-ascii?Q?fCOI/PKgRsxPNY2wqo8LDe611WxYbZZVRY6m6Kp694yf4YhmdlQ8CeUJqH3N?=
 =?us-ascii?Q?vI09RDJHiWfufYzA6g7WuRUA/7Tf1hT6ePzxZFFlzGN+727bReSlP+DHcfMH?=
 =?us-ascii?Q?rpNgZyNhzWGlxd6OgYLOhHwTtdPIC1q2F3D+g3OpDCSZhcmmnPmYKpdjc6fK?=
 =?us-ascii?Q?ofUUvORDeg4Dl7ZleHNmThHGLWoeKf6QArMja3OJl4BBx58wQN/0V7BZVgra?=
 =?us-ascii?Q?TeRKUkOKB5Q/zQR93NsKHM0Zr6BfVTcZKF9fA1lCkmu2+sElvBk+nvz4ihk6?=
 =?us-ascii?Q?j4kgojoWFc8R3/fLtx/UDzH03nUUJLuJJq0vOJNa+TH9RX7qnGd/xMnp1FZe?=
 =?us-ascii?Q?u+1iqY1Jh7Ydg/MELfWvmuoAGyC6Ua+npW0ikpnkjzMPK7UUVIXlSsb5I4U0?=
 =?us-ascii?Q?5m/gi9JYch/2elOq7cMTVmC7zQINquQK2GN8YZlLAC8F5VnJZVP4lNSORPFg?=
 =?us-ascii?Q?V1PoQElR4kMphEsPahs0W+m2s3oggiaMI3TnLEXozheW9iIanleXItFtdSZH?=
 =?us-ascii?Q?Aedz1QyfnBNQZTsI2PvdMAu9IDSBCcaBlAHAZMHfhION8jPt1cTy0Coo/m12?=
 =?us-ascii?Q?g/uJO4F/8IbeulIIe00h8UHzyYyC2NcvfsQwfawng09aJ8nCCLS4ZbTB+tEJ?=
 =?us-ascii?Q?lYgFtGRdwYo72w8mWRXxpqvFAPBS+k8gRiLJygcIjD3ZEc7ceysuE+0HtPdl?=
 =?us-ascii?Q?sJndexJVvjbpaL85KWKlnHSH8lW2uVcpikPCjNp2p6x83d76hxLQdNLC8928?=
 =?us-ascii?Q?64MmUd8Hnk6aQ4D6toKHxM1QNOgz653Zia4NkA57QI5Ze5eNngtzqnH6Blhr?=
 =?us-ascii?Q?NMa7UVqLHTI+fGApXJkkLv4LWmaCI2xO7wSS6kWWkzN5nq2srqUJidJmtw7g?=
 =?us-ascii?Q?7PtUF4td3jLERTZbAFaCblzGRGADp0tIfCte+FhzmVjlgjPMUQLf0eioqV3I?=
 =?us-ascii?Q?s+AQPrkzR8Zi+NMPNK6gBh/p0bTAX/kJSiQylyIX/HbypnT+yKTXsKZzgjV7?=
 =?us-ascii?Q?Q9cFvgS6vY560d6p5wSmOCYjrKNMLAkYPMpKrjprS0ra6sDpM8Bobeq+iUMR?=
 =?us-ascii?Q?EEFCOwDwsNn8YtkmyfjB/KN6wzEXkAoqLOFfDP9xgnJ+14Pf/Cj6FJHTahFO?=
 =?us-ascii?Q?/tJxyxJVqr2BGWKMK0Qo5yqoOqQRHQ1yDi54jKLymAPTSykEh43NPsqsoANP?=
 =?us-ascii?Q?UjIHfvFaikVR7k9oz1jQyex4c5WHDrWao7rLSu8PjSUdIitTJQ2JBbTWes0k?=
 =?us-ascii?Q?R11BLEWSyJ3OZrrTyEtv6JWkaqmpElh1tf66QyhSCxN7p7w9Byc3+1Gh5KO6?=
 =?us-ascii?Q?fUHryU4UVeyYZghn+1mAjfuW6Z7mvwHuGYgQSUP0PbfA/u2O2UyDQn9WbopS?=
 =?us-ascii?Q?O6d0XaYWzd69o+eKnC3mxCPT8lgCP+Iq5QCOWe0fa5DLBWoPOLdKSCvdUsMd?=
 =?us-ascii?Q?uIpdYed2buwTJ+q9OhY6A3S6f8yC5VzIMHWk7qbDidQXtnnHJ+PmBZtRwZ4g?=
 =?us-ascii?Q?zQYUNpLah2pHhnOfR3N8MAeTLAmUGuyDccPhL/DCqwGpp7wv7TmOBEcDRbHL?=
 =?us-ascii?Q?9SuYWAA/icAw8mA9mJwRoHW1A3+Z0+c=3D?=
X-Exchange-RoutingPolicyChecked:
	E4OXEEvxbbmSnOpdiVEQVfsZ31yw1+kBId07LL70KkkAJtzeDOJnPOYROt4OtuklQaXROrlBdnxavDZx+UgRa+9z3uV1ICjZAQ5CgoWLD9lmsB1cvoEqtjxpnxtGjaoURl9vovuUtIZEzOsne+VgvnhH0oZtzMJsbkDP2BPdXk/rJymA/uAQgNC25HhztETPVuC6ReGYyqGMIySDVQ471t4i485oiVYW8jLK+zUC0S4QU6A1DhaoQfGIabPv6lorQs/SMSKBQ17/mqSaKQOUgWl7pAwa5gijxu0IBILnH6N0RJgkdtvQhe2rP8MMKO52y/pdxERxK95pdVWHHN8kPg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	zdoDTzLx6Dtg0PPnVM8FsMH5a8PE8MEFiBjjm4FtUrOox7PdeT142XLzZgEIQETRMj4gyiNgDOw03ZoGZvGVIIlGyGQDBnWDRJeoLsqc6JiWOKaPqF/vSm6izp3XocTl9dEiTjfgNKTtilfXN8wBH+ik5XF/KzAv1N+4n8pxU859V3kmaJtVaKxNpxenPOQrZ46ARmeV7RBmQQSg1S3SOpLFOPG3jytC9Bd+yCnyFWPPMUPzOLxGYNe1/s8bhPFXBcuLa1xEvedXxAu0MU0Zua96pn+ec+Tpymp1+4qZwGlGBKddIvd3Je9ufN9IlD6CJq73Y568n27Oc3dyWhxnKHecvzfru7jF/xybSvV5Bc9Y2QRUZCnwM2FJjcFFNtagyj/B15ijb4uIYgODVzEXqnnbI3O7sQ9GN0KrjfGS2dydT4FPpJERXlbah+Q/OnPNZZcnoxU9v1y1084YlyTYXhtzzK0NjhPBiW6yNZb48A27kHFhK4o/JbLgEXQrhfVBpzYsl/CVVHMyRQG6iH4GnC0ThVMIjaKQdB3d9rr/SYkYz+qcv2hh0Kc+5byBUZ2/L+t8WbsuDAZQPhfQFm2c1YMiQZ033aAVUq3/5SG88ws=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cb2f331-78f5-4982-4407-08df5a8315e3
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:11:56.6495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LxnrSWTV1qQLH8YAKF96zum4XlboRU7ET86ynjoDQuDnr9wpm4b6/r4gTX0CKgLtT8A+xxF17SyLEAvUGd78zwY/4c6KrThp5OCHWclGEog=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB441089
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 suspectscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 spamscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX20MUq6pVpyWv
 YZNq2wS0E1iDmMqdV1yPmiPj/wcGQQUXcMckL+JoMYIhrGFZLi0oPX965zWaAkMiIqLu9Cf3Qb0
 UVtEcqEANOfBGAo5gGSJ4P3+nZsfOtdvSlfxPBgGgCsAXFqNzHPa92HHw2rkmjCGe2Ixy5kmq06
 pEaRn7tQZ/KrNRurlFbQNQXmvzRjpIJgh0Zuk0MPao2Eq7Ic0XZsx4uAs+UrPYrvZbndTe7PguK
 zgk88gTE1ZB0mhOXKSw+tHNagebcRdBtvUJ+6Mm/IiOiaQJVyL9wMBuao/c9Q+yPsszyVxpFQAy
 gS3l1djmnpRqpWiRQDsoHsce5YSOJyNzR9ZNwc0kBXuYQ9YMYtOw/dUaF0yJicrOjjd1ZHMTTnd
 EVlb5EVTDOq4GquIEibgZxsHeFhxvQmZ1idzlp0l5/2BqN/qPO9Ye2Hs395MLyjCjqn1MJXy217
 cy314UNM3iS80nr1pTQ==
X-Authority-Analysis: v=2.4 cv=LKLz05W9 c=1 sm=1 tr=0 ts=6b20f650 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=OWCNXdL9y9cud7I81eAA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: mEz_a_IjtR2OYGyAF4ihiTw8jZfiyOMG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXyFd6R9aYPSlO
 MU12kNlVA70TAi+b87JughAk1/Nx8bMDeWFTKNoUvGyNTywSalb/SM0x+3fTOoJz+lEYWcpX7VN
 pVl3zFJ5R2RuDwUow2gp/zVVpgD/wjIZ+iowQcWFrKoF7JeXHeDu
X-Proofpoint-GUID: mEz_a_IjtR2OYGyAF4ihiTw8jZfiyOMG

From: Gregory Herrero <gregory.herrero@oracle.com>

These two patches fix cases where removing a cpuset partition leaves
its CPUs reserved after rmdir() returns.

The first patch preallocates the scratch masks needed to reset a
partition. The original failslab reproducer showed that failing the
first mask allocation could leave a CPU out of the parent's
effective mask after removal.

The second patch serializes the reset with concurrent writes to
cpuset.cpus.partition. It records teardown in cpuset's own flags
under cpuset_mutex. Hotplug also rechecks the cpuset after taking
the mutex.

In four-vCPU x86-64 guests, the concurrent writer and rmdir test
passed 2,000 cycles each for root and isolated partitions with both
inline and off-stack cpumasks. The inline build also passed 100
cycles of each with a 5 ms delay after the kill callback. The earlier
baseline with the allocation fix alone retained a CPU on the first
iteration with the same delay.

The off-stack build passed 200 cycles of each partition type while
a separate guest CPU was offlined and onlined 405 times.

Changes in v2
- Allocate the scratch masks in cpuset_init() using alloc_tmpmasks().
- Change update_prstate() to return void.
- Track teardown with a cpuset-private CS_DYING bit and recheck
  online state under cpuset_mutex during hotplug.

v1: https://lore.kernel.org/cgroups/20261214205302.12083-1-gregory.herrero@oracle.com/

OpenAI Codex assisted with analysis, patch and changelog drafting,
and the failslab and race tests. The revision incorporates feedback
from Sashiko's review of v1.


Gregory Herrero (2):
  cgroup/cpuset: Avoid allocating masks during partition teardown
  cgroup/cpuset: Serialize partition reset against writers

 kernel/cgroup/cpuset-internal.h |  3 ++-
 kernel/cgroup/cpuset.c          | 48 ++++++++++++++++++++-------------
 2 files changed, 32 insertions(+), 19 deletions(-)


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.56.1

