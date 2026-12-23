Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79429606A31A
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 20:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FnVtLZ8s;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EMmD2LYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=; b=FnVtLZ8seAHcmHX4NKygMOJ8bb
	GVF42mYSOWLZWEfwQ+kqgX4tSw02Uht3fNsD66bimRl8+Ym1J+vGt/HvrUWUL+1H2RpYeptHWagCG
	1NYMTFiYx8zfPXv/o4BnYLznNx7m6a2uzp5ickM90ww0gExRJOWbvKUUcN3EZqTyQOVDunqg+y1Wl
	cVltcjCwfSjUq364LwS1LiX2B053fF/soRl92OSv5MohGeHzrAs0uOgvgGuGJPHUty/lgS6lAbv4w
	V/efUiQzZt9PsyOuqs2kSt9/00qwbyqINz9Ajn9j3vRETob1VaynhAAPSSyZH4yshZpuosXuLHxR4
	q7/aRtKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgT1p-0000000E63E-2Ikf;
	Wed, 23 Dec 2026 20:33:41 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgT1m-0000000E62m-40PE
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 20:33:40 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so618770f8f.3
        for <kexec@lists.infradead.org>; Wed, 23 Dec 2026 12:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798058016; x=1798662816; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=EMmD2LYBYQraFh/Qf1r+Wwfgvqq0F/7UKBEUdZzo8KsizOOpVRuVZuu+sOzN0PPp+5
         HEedMs/3zd9eK8nxvMafSHFCCAHY7kH5G0mrEVjZL5hm38vzzEX9UCUIzxw2wzcdwA/C
         FTiJr7SyEyu0QyoqL0h6D5LvWJV5NA7ql+k04=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058016; x=1798662816;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=USnojn6/rggijBrI1X51Taehrf4eeIsQMyRTj8GDqPe413URFk+aG60fhQffSrth3z
         f9R7XW2QFQ1kGIAfbvvU/Pq+Ek6DCZjaiBPAQr40PWtLBWQuSbzJEnKaeM2j37rPIgCo
         urFqF1rGC5iC9LMyJXWuVx8SRMVTDQ9jc5X2zS4zegSG7gBrkdw+nCaHh+r8dunaJFIR
         SfUH0/2kvXHVe+ZQ92ATLKjdydIsgGXrs0FHJHjtCVVit6ppugUkAVqQMzaBpeF+nYjP
         Eg3zSvTlEgCZePL9kbEslTzAt47JRr/lPPUdkp/0rxiZAT+QJFUR7FvnIGx2Hur06ak/
         7Viw==
X-Forwarded-Encrypted: i=1; AL+hErGIi4fSPuhBo+MPt1rpEJc1TuAf1oR1Msa7PLDdawAzK8TkQued0XOCJrwliI9I2lCeS2FPIw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHMlDKdkNWlFO2/I0zfn144DtvK2Mb5tJeKi6Uz60lEkHUw1zsO
	QiPU+9ypGlZfd5fgAyBPqQAfGAqFJ6qCrI2rrwRwt7mQf6yf2BMR6Jge24bDnLza9ks=
X-Gm-Gg: AZFdTZceJ7O4nBlWlFN9xQuXi+jwscgAzyyzb5GzE7uUQyEhqiVNbz6ifBlwWWIKfFh
	xjuie7Ct6S8yjB5C+xPkpWQ5BCXq97cmn1oNwWo3meG4xBudfljHkbRkDMveH3CSZucUd+oxljN
	k/9r4M0iP1mDTh3O2MWvpzdy+G5apPeJT7lkId9lJW57RooRJl8d1Y+Q9bg0UVvZYOmpYkpFsLm
	RA/K/R6FAjM9MQDxYfNuWVonmD45e5K3bLwLZipnMSTZjgxYLgsdIAfQUx+91ykk+0csY2jp+v6
	SBILEX6C4l0hgsS5VTK1JuAcFVu98He/2T7OeSiJrGv+43pf4e8PcE8aSEsLDno6O0y0D1Avs3Q
	01B1mqyiqZW6fief3kyymMyW5odvNgAeVIlUCLdVtsOviSPNDkUUj3a3mNYkqpdzPU8qaKi2ouG
	odY4FD2qUnmyIEaZz+94ScQOIw6eSuCZ0qBtgnmmLwO0H4Ihp6TZD9cIS50EN1wmKovB6foD1hf
	m59O616fENthhSNqdw5Lzs2CKoMs5JkATmp7C5Rqf+xd4/14AzI0W9f5iGHNHa14vsBYREKT2G3
	ZHLENjf8+0B3Hi+zkFY3g+s7kFs6E2ym0YFIXc2QfApmQiatTKskaEyp6IGSxaU5Snj47nNTDqH
	C/TqN/bs7dtKlELtAB7bgQUbPGwnTHZpW7u2WSmCiFNya2mIIypaRFC1mcJqxGfpo4VbX/udVY9
	2jhlhjXjXxC9i+32P78tYGf1jiJ42gnrPC8LJTNuOgWfMFdjisNfJxxIrzZLRYEtfL9FjX+0gOW
	yn/dX+U
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr123524945e9.27.1798058015954;
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm412610025e9.3.2026.12.23.12.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:33:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <aywwHKQjFVR8qOtN@chrisdown.name>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123339_010594_24A63EF5 
X-CRM114-Status: UNSURE (   6.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Long Wei,

Thanks, I've reproduced seals added after preserve going missing in the
next kernel, and have verified that this series fixes it.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

