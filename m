Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADED0606A32D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+NpiTRI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZOElus/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=O+NpiTRIdxfvxI
	4n4nvwthQ/Z9Hb9OlbHQmWx/fECYK5LxMunwzP1Ht+WMETUI6dd05FSnL+4XgU+RobI0pwtwsFoYY
	uYHg7z1lkm5Q0y5YdnUKQHfTi/drd/dwK5rjaw/C6W/vk5u3ohl1Ve4nelYwLVerbP1YSJcmBW18E
	BuczhjHM5hNgRPXghouRrYB17OlvWpbU7hEi943TMotHP8r4ZNJ0iu0fbuuFbgjejIHXMDMsL0MJt
	baI3uxVQLed69n4xLo7wyrjofTR8qBp4XJnLnnqS30+VRIvyHhXQaJhalZuZbOeia3HTsvLx1A32k
	c9DNTawct425+425HWFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlye-0000000DKPp-1TTd;
	Wed, 16 Dec 2026 10:11:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlyb-0000000DKP4-1z8B
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 10:11:14 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qGAY009168
	for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=fp1qnakrrwTXx68+
	2y7fN77w+1tsY1BBN8MaWRmJSw3LREdLRWq5CoPd7CJ27Qj1UmSazW0HQPK2b9XO
	ioCvAEecIGRKQeJBpMgJswYg8LBUHPr8gAQ+AzfeMtMS7gEUd1DmZGS7p2C7Y7Sb
	xjwS3SCkQ7EbsKXMsrct1bfSHYb+0J+TPufszQTq+qtIHgYge/9SBFcQ0bZTQF1U
	0DRWT1sYlOJpKSYRHH15nmMGesTBBE0Ugq61eFCh1xvb6t+k0wB8eO8BspksIbRK
	d2AvdjEHv0yUlw9jvHDk7+E17kxvKOC9j7Vxlb47sXV1H1W1HMovYP7JSu2FoQQ0
	C+rVzw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g2x6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 10:11:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5603f5a58ddso8333251cf.1
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 02:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415871; x=1798020671; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=PZOElus/RQsrZKd7c1C4MWyHMkvG1s6+c3ThzASaKz32C6a7/HvzQaNjRI9nmu8Ni3
         Wjbf9ktGQ5YDujv3yxjYuz41t8fnmUqT3lAPnv5ap+uIK4Rr6zWAOte7Ox5BPo3SWvmN
         AIgbnSeBYZGXmEK1lWJBGoq9QXMmTdS9LXbBVCQC+0vPFyZwhFNU8ZyD0XtbTlJ8z47s
         yUC8qTpAL5Pucd7cln1kaJUfTWaHmYlR5AEEoXUanlFfEhR3XimbvaHKlez0cY8bgCpi
         YVUjuz8EmtQEn9GQv1vU+tQR5xBkOwCobgOdfq2K23oOVXvqnzctMsZyazel3g0gfSkx
         xgaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415871; x=1798020671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=nnzQORchmad+26fzMfxVgkrn//1lH3/06Ea6zzzcSF/vqCrUo7Bvtdjye6okCQPXWa
         88eJMdSKYxOLz7QlRBvzHj3zEl2N+CT3Tsen/PqIyiZ7CBpkPhbphldYxiWL/jwBimzV
         q1rrMRnc06dtGSppynxVhHiOnw+DU3AKlnanQW+l+E8Njspqg0jreQotIFlPpY+ge2GK
         pGKtTtxms7Vnk/ffHnQpHJPnqON8Hl3gLjLMnJ8oJicGJ8VpxBdWsAWoS9uWeKB1WcZR
         bRE0CjTxw1YV84wqzY/cJ2rQsSgO4Pwo5XaGFF4B263/eDA89f/NkuvbrytaQGY40ki2
         BzSQ==
X-Forwarded-Encrypted: i=1; AL+hErEb1ds+Tk1z8tBdPaP4KXIe0jvd3UoNVwk7yBYM7HvEJ/XXE17WtdpSZz0CGIcRdCoy3Lo29w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqkrqkz4zUVpeawIQnl4fiNjkFhDrT1uwM0ZTDeHv0JnFAusSG
	5zBWpaCEsJEd63vKLKIhUlAzvDYaIT2MNjTlSfWRvnIBbbm8Oqj7AG9PbLMhuA2A9L8Tq20lQBS
	Un8rQ5XzyPrKoXT1rkHzQJif+cEpmhSeZ6ZM7Z4hThg8f8T3cAQMKM2cGSsk4eJ0=
X-Gm-Gg: AZFdTZeFRoovIoVhVHAfgwGS/F6rVmzr0Jlf21KT4R1M8Q/l/epzVja1t4T+/FPT/2c
	nFxBq30XNOUogWUZGbnAhLROEqZLGN8Dg+RY9YEtN41dYRr5fozS+7G3BJnfELlFaGTGneH/MGJ
	M5x/bDwcOfVNTZ3R1/0PHDIfCS54+sL2+I+HOxosmYOa8UVIGC0ZMtEflnrtiY5GjQ0efnvWXmj
	r7CX6NsUmGRuFKcMgA/bwQOThzlxPw11xaUPFS/x3iRI65XmcUPXavnlBVYlr43ap7T36JqfMsJ
	N9UCTFDj/y4VJzdJZRYpd1qzlr99IcvPIh3Vd7447to4wwfEMGOsft8r/FB75OAiTGnTkFx33ZG
	26UzmY0UgwM+eIIh7Q6K376juLsI+ONK19p/syrfBw1Yfy9fKatG3ILP1kMb1WCYJZAYZ2buiKx
	sWi8WYJ1y1ETo4mQ==
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20188111cf.21.1797415871400;
        Wed, 16 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20187821cf.21.1797415870810;
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm1635492a12.15.2026.12.16.02.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Message-ID: <0f9ff2a9-d812-418c-a494-348b497e309e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: Jin Jo <jinjooo0321@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
        linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: hxti5Jjw0r3l-U5MtJp0Oiq-m6SIVuNK
X-Proofpoint-GUID: hxti5Jjw0r3l-U5MtJp0Oiq-m6SIVuNK
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2263c0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qOQG-nqM748sf2GxuccA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX4z9tIyK8m7as
 bkuhiEKj5QcL8rd7UUTjFui14A3qdSOEaI3C61d4Y96LL/aNg0BzydmouAi2JwkgbLm5iiOFuzA
 CSa82FTKgOr/93orgRmSvcc5aatPuhs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXwg52wJdk7w0J
 zdjBsscygKTIeoLFnJjCag7GGZtxz1LVAGgC+jSwUxk2Y/ADDG3GLX7fdurWe1TuSQA2fCzWnkn
 jZxUSuTchBMKI/y8XTqHJ0jt4GR/829ITBz7YVxFEaJVY0NxxVoVREuccwaaGZdGHS/ewW8mrYl
 +oXG5ta7OTsV72DyH8Ng4cA3keZ/N9CUzuZKOWjd9xi43wEFgRvLGLSJkdHjaG8Q2BV5hWEgle3
 dMn5DsLDGK9he8/ojgbRSUWnzojCGA1ZQ2/BHO4zP8ht/QdTd5nDtBbj55hchjNlBQa+jWAB/qL
 g4+uwDpNgEkdAquQ9HtWCUa5pt6tLN4HrBjGM47S7G3Aoa69l+rS0e5CUOgCUC71o92j8JbAZEa
 EXY0rydEzljdKj57DAzw8qKNsQ+bnBRFuU4EjDxEpDfywD5eGl9bWGWr9yLW1i4IbMULR+ERHJq
 Uw0TlVSN05bG9nwzUWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021113_632016_65DC0E0D 
X-CRM114-Status: GOOD (  11.93  )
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

Hi Jin,

On 12/15/2026 5:11 PM, Jin Jo wrote:
> Hi Georgi,
> 
>> Figure out if "ceiling" the right exposed semantic, or should it be an
>> exact target that fails rather than falls back
> 
> I think an exact target would be more appropriate for the
> ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
> ZONE_NORMAL and the migration succeeds, we incur the cost of copying
> the folio within the same zone. With an exact target, if allocation
> in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Thanks! This is a good argument.

> Is there a DAMOS use case where falling back to a zone below
> target_zone would be useful?

Probably not. I will take your suggestion.

BR,
Georgi

