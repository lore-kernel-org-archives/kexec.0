Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F698606A31A
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 08:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sMAOSo1c;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LXNDD5mw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u37z6euNdofdTTwp+S6jmVxvOEaxo/B2VBW4TLFJApk=; b=sMAOSo1ci60u80
	65QvHslxNA4Tx8gr+HXYyAzIGyE6npXJU7YhwvlgXfaBQ/lmamN93F00llnfNLyroEJG6GlOn1qUL
	1ShW/mkdZkg4RkCeY6ZwUc1IiSd/lLIuuTTy/T4kfNoRM806sLBT5dkgMw/8tCOdrR6FvNxxPtPpw
	cSuw+abALVYxRpYMHJl8couWxQfROVWCfim4ZVDEoHTKRJb9LhLnNNWK4gSvXsohJNbalQtaEmwpc
	FBf5EVLa9/aHLl4urxG6imjUfryUDLfdiDXpnO+ZonI8TJb5S2HFkHPtqAGNXnrSPh92oXRto3pNg
	4A0WUqn8OJ0Ktf/DcSPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYM4-00000007Pun-2Gkj;
	Mon, 21 Dec 2026 08:02:48 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYM2-00000007PuS-1SAf
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 08:02:47 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80HeR1069226;
	Mon, 21 Dec 2026 08:02:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=u37z6e
	uNdofdTTwp+S6jmVxvOEaxo/B2VBW4TLFJApk=; b=LXNDD5mwH9m8Jxzm0FTBzU
	CSGtnshZIaa/uPDXiuHOJnrMH+p+gUR4/+9SW2RgcEFPbD6PWkmhOLYNDhj9244J
	XqiQDvJbrCRP39OHe1LQKEckBsKLYaj/FWKeacVhLe+8d/6Iai8qcmn4cwZLOSrH
	Mo+NOKAW1NDYhgn1Fewua0lE+tVY4tmC/5iNte1aU0CBPHFJst95o0PgxsiKHMjj
	AzUkkKK03EZme+6AChZP4mAuWhctnYo9fC7Koc4lR9c5d3s/WMevPzSvfUi+Zr49
	4dCv2HVSgj0QdPtSzHMqDEYiFp9Easj7F0qwLtXM37ZSSeP9uaJVHKoT54aumWhQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yncw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:02:22 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oXUM1985828;
	Mon, 21 Dec 2026 08:02:21 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffus8g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:02:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL82KmN1901562
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 08:02:20 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C49858054;
	Mon, 21 Dec 2026 08:02:20 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A91D58066;
	Mon, 21 Dec 2026 08:02:13 +0000 (GMT)
Received: from [9.123.5.193] (unknown [9.123.5.193])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 08:02:13 +0000 (GMT)
Message-ID: <347ffa95-13c8-43d3-8435-6f20b1ab0b33@linux.ibm.com>
Date: Mon, 21 Dec 2026 13:32:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: Srikar Dronamraju <srikar@linux.vnet.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <2d9d28a1-96d6-4d00-8fbd-31d995848b5e@linux.ibm.com>
 <ayYosrmFaJkzi2x5@linux.vnet.ibm.com>
Content-Language: en-US
From: samir <samir@linux.ibm.com>
In-Reply-To: <ayYosrmFaJkzi2x5@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX68A7s5+60RgK
 1Lt/77bsTrjc7ZwunMwn6SEsnU3DKQ0TFZ5pPhMZB8KAGBbv0vieS+ck2+WIM5WJBGMw6cLIkIc
 sjzRH53HwPU+VEGKogiUD7QZekOQzEc=
X-Proofpoint-GUID: 27fLwFNnY05AznLzXOrkrZXXg5-t2Wda
X-Proofpoint-ORIG-GUID: 3L3KtCSLyHFLzW7p41kxiCMCR4Ba8Vyz
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28dd0f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=NEAV23lmAAAA:8
 a=VnNF1IyMAAAA:8 a=IFdw6vxXMvQARZg3W_cA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfXys8a3eV4ZYO5
 aqVNsuwBafGHZria65WoaFNDlFOIX/Gn/v+GFgKfNgRhqC+ckhFXHXr/7+pEVHSg3yB1/i8H8PH
 ZAQtdDzNjVRaLUDwEqzsHJXxDQAz+/jHSmnDUnNaYLEWY4kuX80ldKyQqFAKSNByr0OHY/+yspy
 tEZHlBPJ21qbdHPiD9lxbmt6LyXRZ12i4P3qVJ7ONuojjRGCR4bIx4jcD0xbDH3mWetMUK03Otc
 Ju1UI0bm1cDkYmm/A3SOKjmaus4X4ju3EjjyU2gQ7fNeWKptvFkcVDFX2wujfjERmdfUglkZinU
 xrD6ED0ktmx+81tPHpcgnwImAclKcYWZL5WwxTMlTZdB6/HvY6L8KN5iWcCbunkwQsA6nlfkMkR
 wGaspecHEeY9eQOKhVf1Hom+HiFvSU4C6IjvIZ7nJyoj82JLgnnVujE1iidZqn1pJYoOPyztRln
 WbE8GhGHaaSlJM6Mhfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_000246_417162_A40A641E 
X-CRM114-Status: GOOD (  12.14  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srikar,
On 19/12/26 12:18 pm, Srikar Dronamraju wrote:
> * samir <samir@linux.ibm.com> [2026-12-18 18:15:10]:
>
>> Hi Srikar,
>>
>> I verified the patch with the configuration and tests below. No issues are
>> observed.
>>
>> *Repository:* https://github.com/linuxppc/linux.git (powerpc-next)
>>
>>
>> Test configuration
>>
>>   * Architecture: ppc64le
>>   * Cores: 10
>>   * Processor mode: Dedicated
>>   * Kernel: 7.4.0-rc4+
>>
>> Tests performed
>>
>>   * DLPAR operations combined with SMT on/off.
>>   * kexec boot of the installed kernel, both before and after DLPAR
>>     operations.
>>   * Manually triggered kdump, both before and after DLPAR operations.
>>
>> No call traces or other warnings in dmesg during testing. All tests passed.
>>
>> Regards,
>> Samir
> Thanks Samir for testing the patchset. Please confirm if I should add your
> tested-by tag to the patchset?
Yes, please feel free to add my Tested-by tag to the patchset.
Thanks!


Regards,
Samir

