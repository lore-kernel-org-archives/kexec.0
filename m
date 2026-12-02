Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68D9606A329
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 08:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3yKtnf3z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhsSnSWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=; b=3yKtnf3z1L8G0L
	aJHc/W/pVuOsS57MKhXSEZc0e7Ma7NP2WgjePfXyhCtyraxo9iO2lBGCzfVR4WWODJ6KcVZsiLqjW
	MNXxwUFFSETfF/bMAEYhiF50oFgZQN2zdWwVVNOB3tMBRK+06YFX70APemGtKmywJYAonIKubABAu
	49t/LHVYcu6JPIftXcS7OOkuXEPXeRbUsVOe2MX7V5CSYSriG4l/YsuS0bPwA0+CZ+CdjvAausELs
	+bScQIDQ9M6qDBTLX8hXblzMF7ZPup3s5MrHAusb3mJH355/WNbLARenym1q6wa7++y4GpBMamOR9
	k1A2iJpV3JnvvOE24Ltw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfqt-0000000AgPK-16T5;
	Wed, 02 Dec 2026 08:38:11 +0000
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfqq-0000000AgOQ-0o8y
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 08:38:09 +0000
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so6344298a91.1
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200687; x=1796805487; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=;
        b=jhsSnSWC1oNuxgfqJ2yRBqgrGDUMKaofEpObYHSvqMJgzUWUJvKP9a5KmpzN24FiXL
         mT+y/EU6r+IGtcTZf69d2OTwY0GiDE4Qk7sg8oYrUbb7mo1htABrVIYPH+VYfapsNzwC
         cI2juFN/19S0Sl5o09My4wgb0axlrWda2UVFGcwzAkjxwKVwBSGSY2R7zNrMAn7WOA6s
         cXcNTkej8+LPAwK1iCyGRpnZg52YZPfJ05tC3AARMwCrVNhxsI0qqhSvrm8cYnVIY8WN
         MKx7/3Q5F/cEdidZy3qbu4q+vyHf8vP3KiBaRSF0/btDJz0M5Y5oN2E9yZ7+jZSQ3ANU
         y+NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200687; x=1796805487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADQU6WpLWYeVwbnAtRU7/0Lc7zMBSPSQpSlSDEoSvvg=;
        b=pRvxLgpAZdtEa80xizpnZgz8sS+7+Z5j3AUi+t9kp9CukrA/IJzi6WVKjoXgx9HAjM
         5BhQTuxs/EiPvsiDQbbAFFGoe+5Q/nVPMGlI5BAQAS/SNJZPaV1zLsb/o6WAw4F9zg8f
         XMnfr7G4zp+e+KH655L43orvNAFXaI2kBTvBfsRFpgIrorSM5C/ZvULgAhdsQxEcMHU7
         3vnu5Q9hjTyWOwKJSrwNTD2PYwhECdDkN/m5HFVOFn7MxsrH2Is5+Lx4daZVVsfVDpBY
         V0rEeW4JtqvseqJ/cA9e4TC9t1zavYEcooSOjRu+UcFK5ww8bW9obO1lLHP8rmy6z+p0
         f3Jw==
X-Forwarded-Encrypted: i=1; AL+hErE29+XRD/7slACmPh6CY3znB1XBNrQxVniNbWWcrmNiUvRXL2PBxYU4O+mcPQx++2+tefnFBA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8l00MBEx+WPwK0oAYrH31FeMd3aRrv+6KnVX1Iz+/NtbLoOr/+
	QkmqbzRBK1MCDzASRJzvoQRCLAdRz6B9645X32B6SOTKfPoq4TGlobsS
X-Gm-Gg: AZFdTZef2pQ5w+Q0+K+wniDfNXT6Dko83rmKu0wvAdhdIOn871ONji80/nVPe1Wy9PQ
	GUrszq0qYkxUt8qx1f4Y+318jhT6Vu3zP/A6cl0dT15nF85iGVLR9xfz3XF6Xl4J+j2YY3A19FT
	w05biG/HY9GqXfbR2jLB7FdxEh3ND3q5bh7CGDrrp/20SPOlMCyiWZe/gU7xvWhbhTB7ZfPSeVv
	ZBVc5T8JHfBCOZkvgBt1zI+Up7b49JyO5YzXCKvUijv51C8W6JgsOINguI6XbwueymctZQbk8E9
	kYpciHCvnJHIPER71JHQe1FeEe0fs7o9ONsa36KTmvanv1bSfZ+zzEN3wjtwhVH9w5Cgqp62z2x
	c9dTQ38iqRxYRoy3FMo+4iwTTV8nQMqB04KtPBx26U8K5NCiDh0KBqHn4GQOmNOLbKJi+ZUq+Be
	zLaPh0uy2p+PwcdNacH0gYxZyoGmYF4ZYwg1+46J9t2+ESAcXDIzJnFdc90WBfSROEd7NUWnJCC
	2MXJY49YlOUAs6A8CUXFKh2oa8qXRortwNlGEWRbS2T/6QhgAoCSnznIJnd5E+JpBagR8Fvglo9
	dlTjWheXCxoq30HYFynW1oVbyN4gGslWrX7d
X-Received: by 2002:a17:90b:1d03:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b41c9bacc7mr42272844a91.65.1796200687104;
        Wed, 02 Dec 2026 00:38:07 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm18196763a91.14.2026.12.02.00.37.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:38:06 -0800 (PST)
Message-ID: <1231c02c-a771-4e8d-a3f2-43d100baadda@gmail.com>
Date: Wed, 2 Dec 2026 16:37:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 0/8] kdump: reduce vmcore size and capture time
To: sashiko-reviews@lists.linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev,
 rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, kexec@lists.infradead.org
References: <20261127090723.741253-1-chenwandun1@gmail.com>
 <sashiko-outbox-238580@kernel.org>
Content-Language: en-US
From: Wandun <chenwandun1@gmail.com>
In-Reply-To: <sashiko-outbox-238580@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003808_235813_862EDE73 
X-CRM114-Status: UNSURE (   5.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 17:15, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 8-patch series:
> 
> - Patches 1-6 and 8: no issues found.
> - Patch 7 ("of: reserved_mem: mark /reserved-memory entries with..."): 2
>   potential issues (1 High, 1 Medium)
> 
> A detailed review has been sent as a separate reply to patch 7.

I've replied to Sashiko's findings in the patch 7 email thread.

I'll send next version in a few days.

Thanks,
Wandun

> 


