Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBB9606A31F
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 14:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdBE25Kp;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ftWmYGzD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DjqGKSXeFkBO/nsksoE7djR4ZtF4oZvyUieRkZolj9k=; b=LdBE25KpW1j0z+
	gSU+pCC7V5jumIsXi3TUao7aAsAr4BrysialcD1l0eNJMH3B88rYgtn5icB4+wxp/5tVHlCXqAXip
	K9MD66PY7hHmwiS4BFM770tXgUXxItmA/fNcPN/3ZU/oK9qgSpOA56I3GKTCS3Vcr7B2xPJPcIYSA
	R2HB3nLpijBvhe/0tPi5VIlY74Mg8a8Wk3TCPDQ5HHCcIPGcdMFV6BLbCWUe66VqvzpzLDGGF0w7i
	A9Fy4SYXQ04VcxgsZzphA+wWBV+KdCZUTboRlcclYPVbF95ZtLzgNSuF9gmsRpedJarBzws4kqNJw
	6fnRA7csbuq3Fny5cx0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHNL-00000000Cd4-1Jzk;
	Thu, 31 Dec 2026 14:43:31 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHNI-00000000CcE-3Wcu
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 14:43:30 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVD0Yh04015515;
	Thu, 31 Dec 2026 14:43:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=DjqGKS
	XeFkBO/nsksoE7djR4ZtF4oZvyUieRkZolj9k=; b=ftWmYGzDKN9SkEGy3JE2N/
	/Bki6vpCbG7WngTwgsNBztLe0WjqSNqSxwZ8AnkY6cmCPu5lZIjW+4ayEcunFmYM
	b0rzCuaLQC/hI0Xs+gyd071qLk2/QbDG5caCqtX2Cnzv4Zt1g7/xT6IbF7UfyNZ6
	rla3XIQtQEFZep8j9IVDk5D+jtDNLQ5w2UqKLoGTc0UkgplaKJE+Q3JFpDKRvK3C
	TQVdlMkzvd9cJdDi9bRNqn6pPpHZjQQLNdxR+9yLQ8Bp/GGpSxZU1NSYeHrSY9L4
	i3xjup3W8Dp4gRSIzrEFHoy7QAe5YxDoNrcSQkrqT+E0G3UUKNq/eAc7duIVaJ5Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ea094-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 14:43:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCnIWv2946882;
	Thu, 31 Dec 2026 14:43:11 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabg9j3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 14:43:11 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BVEgEhs30540450
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 31 Dec 2026 14:42:14 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B52E05805C;
	Thu, 31 Dec 2026 14:43:09 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 69D7358051;
	Thu, 31 Dec 2026 14:43:05 +0000 (GMT)
Received: from [9.61.250.1] (unknown [9.61.250.1])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 31 Dec 2026 14:43:05 +0000 (GMT)
Message-ID: <29400362-cbf3-4337-babc-61f4bec7375b@linux.ibm.com>
Date: Thu, 31 Dec 2026 20:13:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: tasmiya <tasmiya@linux.ibm.com>
Subject: Re: [PATCH 0/1] powerpc: Fix usable-memory parsing for skipped LMBs
To: Sourabh Jain <sourabhjain@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
        maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com,
        sshegde@linux.ibm.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com,
        stable@vger.kernel.org, kexec@lists.infradead.org
References: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1NyBTYWx0ZWRfX2MtfYnO5MtOj
 v6LSk2D1HTckIjhfu2S/SpmXRwCOpcKhLLEM/upbfNITDP6BSIi0txesAYQ+WUaVUbGYxSmMN0p
 oJbz6iceHW2y/7dZ01Jd4USjFWpNKlM=
X-Proofpoint-ORIG-GUID: KU5qF_DAfXfLP-qL_uX70nRizc_HzSTt
X-Proofpoint-GUID: 4OthaV_JqyZBms2jbMVseb2Qxi9ai7k-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1NyBTYWx0ZWRfX0fj9t/oPrmn5
 uVE+Au+D4l3Zsqka0t+aINOuVVMQq9rBxgCYGA4D54S6Jhw7TWMv032f2h+Mm7X8xCeNagOC5uU
 UvFru+uE3fvXGoaokD4UR+PxhiFBf/iHnDHnZIaUyGIFJynDo6ruDT8kcNidiKauRRzjY1ZOaLa
 dBq2nf5O8RAts/NCEZcerONIwXMkSAQl6sP4Z1rQgrOgW9IkMX2SAUcbRo7lkCuRomIDBEH/Qax
 VlmwPhnvjtEj65ZZa42lnudspbkKKuIsNK+uVOSVRE5cOqkPGIB35vDkMIea/dJdu9lslmX70dh
 Tc4JaHSrhbzYD91RIvzzYZkNy4dIc7OpTyy8W9msc5esbYW6YSeZI3/5veAi+QWSIb7l0jYUDbe
 DcHD0wx9ahHfE4Lcjtl9vjyoxuYfV25+CTgmTSEFcwf6gq8tShaIyj962LhtgaYOLSVNVPzewzr
 fyXwVWuZVr82NGWwrcA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b366a00 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=N3Qt71MpFtiJLhKNUQEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064329_003417_B52A115A 
X-CRM114-Status: UNSURE (   7.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.6 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Greetings,

With the provided fix the issue is not reproducible.

I have tested the issue on my KVM guest with coldplug/Hotplug/Hot-unplug 
of different dimm sizes (512MB, 1GB and 2GB) and also with different 
crashkernel sizes (512M and 1024M), No issues found.


Tested-by: Tasmiya Nalatwad <tasmiya@linux.ibm.com>


Thank you,
Tasmiya

