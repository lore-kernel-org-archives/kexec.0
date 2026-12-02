Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CCF606A339
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A3V5hSU3;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3Id3KHV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=; b=A3V5hSU3hrA9SrYneFqm7JPuDb
	stdQbBF2nPif81ij0Oy9ctIDjMMgfIAltd7qCNeQu/HL+g+26JTRkj/MWWHiT6qHy/zSSH5a1LBPs
	sUT+dRgLnRFUuwWTq9K5bVmNGPaYMHdCU4+w7u4o2ctWSVsmYEEEvcXR9V47rtCHQlk8dslzymRqw
	WXwFn2zPFt/1sHYeRmfNBz64lovPmW/061v/xYaECI5hcitBMVW8/lYmqWVDSaxvQMddeZfLockW0
	cps6UCjHqaQTK663dwRm21K0ylo0rFv0DcLt/csCiRErasgCnwBtv4xO9nu2riFBjEJrS8KhMls5X
	bAevJdIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrAb-0000000CldT-12fP;
	Wed, 02 Dec 2026 20:43:17 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrAV-0000000ClbS-2E4H
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 20:43:14 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c41dae9db9dso459324466b.2
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=c3Id3KHV5T1G1kPVN1kqKzPFe0vBMdS3etfP2oO1k0KLMEESGWi7jtaNZHuOGnWrJv
         QSEK7dja2buqYGm+Sj0YkQcQkcXvuPhaOxNTjwsdUTdRrOWHfPWlmIP6JvAAFmGU4ld5
         /NSE9QLNl3NQ6rV4rlqm4Aif214DnFAaaE6gmS38+4wpTpAvydYbLUL+sHHE+9G8yLRX
         +IVFg9MyIqV8K9s9wMZROgAHipfQtYT36dlqGWiIjGV2gUgf0Be8B0XbI2gaMjVgqVga
         ZTe9oFg8+1cxKCwIRfDIRd11FHBDvH3QMrmz+SSLdTDkfxudjF7ZBfg1g7YeIbcqKeF4
         y3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=es5H6W6JaGZDlHUpdshik1HP67jvJQbcArvDoDVSxRIQd4b73JADf9Ktep3dNMQR0B
         kEdn3iKzBHHO4Anw8I0IwKJvrOlHT+f4oDjMZFlM/3a9hsiPudYEHmecn+9jU8s0O2Id
         NwLuSMvgFJuzzBjYoPISjhES0yBL6SYfTVrmybuWWrEVUWPvgL9PhWl1gTTOkYN6z5ns
         OT0GllP4lDcVcz7KGLxPyBCUw4NsV5skEyXY3PqwaysW75dIA2T+SnIMkSz+uJxNqOde
         KujbEWQ5aQe/2g+6qby1QxYpAQrDbwoAI7Yxir9mzatkkziaMg0G6c3No/jeUluw/+nE
         z39A==
X-Forwarded-Encrypted: i=1; AL+hErEp+XewY6pg81FVXwNHsvX/cuAYxhXZptgTL8O5+wBybRQDBUM49g6gwinysiTTEMnawWvkbw==@lists.infradead.org
X-Gm-Message-State: APuU4Z89QExPt3lppZtaxipcevmE5KPYG0oh+48arVOFQRi1KzwNz6p0
	EX6vPpEnvuWm2FuOFFiuN519yIT1SloixYiJDoa2tq82zMwgleKE93tFguXDK4XEWQYFbPQe0gb
	1Xu7pzgomgleuM5jN1A==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124311_574064_C28BCDF7 
X-CRM114-Status: GOOD (  11.87  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

