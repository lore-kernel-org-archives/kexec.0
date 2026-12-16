Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EB5606A31F
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1TMfmfq8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eHYEohiE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=1TMfmfq8+0GPS2
	JKKsRMQBE+3t/4aiKcg0DTBUMz3MxuRjzTD0FlRtbHwX1lvZteQu+eFgFGYHG5V91PGWSgC3MjS2I
	JAX9v0s3DSS364YGM5aGCx9HiY5dc39i0tyqgjow/odlO/uorVlhPH1CXkj4zfkxPMP2mPPYcQl/L
	fRn0G5ZB+LVtjX0MwmNn1Pl7zDFrSF3TyB10s7eyhCaUvLVlTGCkr5+9YdMcOQRBhHJutpKUQMXsw
	BXcFgg+lGcfmWPL+RSuIVG0Bx2YTU0FmHxUI4gkURQy7i9GAG/FI91XqTXGJKPILitgbA5RNT6VCH
	m9WFP6B2x+C10fAllzdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzM-0000000DWV8-0njv;
	Wed, 16 Dec 2026 11:16:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzJ-0000000DWUf-1DiO
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BL0H3034859
	for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 11:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=ekxjbUDG10sFMvG+
	s8oexUDe2dEwU3vZaa9/EmZXrD03V8e13/Sqk6nycxRLZWUMzasKIYjM7BRTQPbK
	Dgyv1eBCYHSy2bx/R1kNB8yXfpZxQPEK10C3C/tHxU9I1yffewC2Ns5MDAA0JVPr
	NVsy4TZMas9D5PHg5cQteEnhbeLVLAjMHp+Kd+3tje+jlfIfQ1twt9WzDDd9Qma/
	3mbuba2NBtAgACs6f0lF30VDPaidtEwITJJTOekYAMiGZlXQhUtYAu8+JT9+ZwsD
	R4LCo8vmWH43r6J8R4RDAXeCEjeF60MUFWDjl3NmseNKx2TaimoAXQrq/145eDrM
	hc7RjQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tn2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 11:16:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so296381385a.3
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419760; x=1798024560; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=eHYEohiEfhla9JHdek5/pG+vmzsamDlmHtRmzOc1OLnGFwl7JpMGTZpeOqWqDe/Ft+
         +Onuqt/K8SaJPKemn/KFpl4A9m59CbIAaJJguEqjwW08YdbCgRZxKp738saAT1wHYYsQ
         7BV8J2rhmfET9nvOVBHxJc8yhwibSk+8DZ0SxO+tthzoPUlqf2FBzSV/7M4xT96utb6M
         ZcBtr6ZuHZZsZ/eL6uWcP6DV786DcG1rAimWPrNyrv+wJYRUp0N2912zT0tw8VAarhjf
         6Y4xxN9/JK9CNuv5vpLxDH14XBEMakvudTyJS0CYL7ADENyB/6qxhWAnzKHLvybGlaYw
         TySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419760; x=1798024560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=JzCcJ2DkHQOuLvsmXz6R2mtt6XBfYkeibGfXc3mJtJOD8irySlTun/cRrQtS/MYpCk
         d+1EnCpT2E2mK7Um55pYULzRTFGbWGUjx6diUEBfkavxt7BLYF+RIaRiffR4YCsd+jd5
         MstL2FrTyw/BVLYkWG4KyqcZTaEtc4nV8jJlz0FV092snLy82uQ3tpLMQfXvyhNkubPd
         tV4cZHxNnwbZYo/QgEBv/5+DvPH6jU8VpsNi2hel6ctmLzzzAM9s+xQI0v+LovpI6qaz
         8KCgA2cF6zAB5A6eMSZ2n9gmbKWKI8e9L0azLB6zz813AKF7SGQW0f2RqjNX3CYC4R35
         37hA==
X-Forwarded-Encrypted: i=1; AL+hErHjwv3AXaqRDTj0G3Z56EQ8KQIVGlgksKy5cZI9hjHmacKG5HuEf0ekdUgeRzl3/6LgymS4lA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE5nOCktRvEJvqKM07T48WS7j3PUt7UsV4E5NeROx7DRpoF8Oe8
	Ir3gLDjx++9Bf3qMRQb6EsNeatGxjrWa7BAZ8jExMYgy2mrSbm87N1Vnltb91FKNyOydU7Dv2zo
	I1LzxD76U6L+1md6ceNqjGZ9JV/NclCu3HESZXcKiixtfe50YmVP/dg3yQ3Uo59c=
X-Gm-Gg: AZFdTZeXLpjQZoC33XPtNjUOvA0nviHT+Al1tTwxeTIAzhXW1Mj80LVHX1UwEb/3/qh
	erbquynQGHg1gONWPPkaA+3VG0k2g3midtAoJtoKg21QK/LSslQTn+lqUomv6gDE2H6TMlH6mMu
	h4Zc+utzZHUO+NeS2E9brU4hbuDZW0QV4BohB6mRq10mMwnp4SdLfp4I/n40zMfssawkdO04DA8
	Z/or/6lnA49c14Nw63PVhw9nogBCEV+hV1tKoCRUPb7GH8ItsYpKb15i5l80ACC5LQ8TA61aIVs
	Z+7mOuwhk0pInQTOHNT3y516JdxYZiwcrr/YOgpOGGChlDoHQI/t3IPbY4drgNapDGQMcWNuweH
	AdxPTUfwCA1/ndYypNJyNSkCQcIQuV34G0eYR4pKkhNml33x0gZSPGEK3MZJldYafIgkBWjAK4h
	pue/s8FhRvt0zEbg==
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39539261cf.52.1797419759583;
        Wed, 16 Dec 2026 03:15:59 -0800 (PST)
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39538751cf.52.1797419758976;
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm69789266b.78.2026.12.16.03.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Message-ID: <159fcd5c-df8f-469e-97f1-be8abaf26a3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:15:55 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
        david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com,
        liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
        mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org,
        linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de,
        gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com,
        rakie.kim@sk.com, ying.huang@linux.alibaba.com,
        matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
        hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
        harry@kernel.org, kasong@tencent.com, baohua@kernel.org,
        qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com,
        yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215151851.84985-1-sj@kernel.org>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215151851.84985-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX7SoW1z9NeGPc
 regqwx4kJ3J1Hj309SJcA7elXpohOVQKgNkAsTHOI0OVLcWNRYFHNrT13O6xilbbfZL2BV7onR4
 HqxAcO8LajzOC7T3TQcQ/7bkh/KXNYc3SRDQnGDARE/DTTdjxiW5PS+pvaCF+umIYdo+ZYwjHDr
 lwVB+mpfmYedtFYGIupfse+uoXAqlfxtB2PhcxKBo7Kfup4sGYnN2nf29z/zeNFJpd5epRn8ACH
 xfqwXw+aWf66QaB2XBz/YDgEvERdIARXZBmE7B/wJrE3agE9ZmiBoQVFekNZxLDpAfLXuRIs+xZ
 zXibw8XIRGSO9jDcHW3vhve9lvzIXVTfvYYKlhOgQjMnGAU5FDNFC+hgGYDUpE/VFoyVmwrvS7N
 KmNpOnUBuqsgm8DraqxPM/1aPaaAT1rrLWDPUWW/Uu2DHwO8iEtADHZ7cINv0w6LU+UIcCgVPuq
 kh35lZtU+arkD9US6og==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2272f0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=lAoUk9JokLukCJM4c90A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX10eKpJ8qb3fI
 zfRxZBN4608ST+71zhxs9JlrSo84uV+w/EZP436X8Rpsm7REUzKxoXO3uJhD6rkH4cz+8GxByuM
 piySSez/+Qcr4PXLPkvPcS64p+scue0=
X-Proofpoint-ORIG-GUID: NA1CNZQnWSGnYXBkstmN51o5zfQAn637
X-Proofpoint-GUID: NA1CNZQnWSGnYXBkstmN51o5zfQAn637
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031601_461306_0BB65809 
X-CRM114-Status: GOOD (  23.64  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SJ,

On 12/15/2026 5:18 PM, SJ Park wrote:
> Hello Georgi,
> 
> On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:
> 
>> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
>> specific zone of a node, so that occupancy can be rebalanced between
>> sibling zones of the same node under a user-defined policy.
>>
>>
>> Motivation
>>
>> On single-memory-node systems that use ZONE_MOVABLE for power management
>> (e.g. phones and other embedded devices that offline and online memory
>> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
>> node badly balanced. Offlining migrates the movable pages down into
>> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
>> movable zone comes back almost empty while ZONE_NORMAL stays full of the
>> displaced anonymous pages. Allocation requests that must come from
>> ZONE_NORMAL then run into reclaim even though there is plenty of free
>> memory one zone over.
> 
> Thank you for sharing this interesting motivation.
> 
>>
>> Nothing corrects this automatically - the page allocator fills zones in a
>> fixed order and kcompactd only compacts within a zone, never across zones.
>>
>> This RFC adds a generic "migrate into zone X" capability driven by DAMON
>> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
>> capability as the existing node-to-node mechanism cannot express an
>> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
>> of the same node).
> 
> I will let MIGRATION developers to comment about the migration side change.
> 
> DAMON side change looks good and reasonable to me.

Thank you for looking into this!

> 
> [...]
>> TODO:
> 
> It would be nice and helpful if you could share measurements of the benefits
> that you can get from this change.

Sure, i can do it.

> 
>> - Document target_zone (ABI + admin-guide), add sysfs selftest
> 
> Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
> is fine to document ad add tests later, in my opinion.  Especially selftest
> could be added later.
> 
>> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>>   vaddr weighted multi-dest path stays node-only
> 
> It is ok to have some DAMON features that not supported on specific operation
> set.  We don't ask all operation sets to support all the features.
> 
> Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
> keeping it unsupported on vaddr.

Thanks for responding to all my questions!

BR,
Georgi

