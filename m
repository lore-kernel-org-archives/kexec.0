Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9371606A335
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WYoiuCj6;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Qwu+LhA3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=; b=WYoiuCj6KaiXAerHd/b+3JPXK/
	5kypO+Ulq1dHQsqbIeX2ZT3gaVkp9VmCmmwIRmem5iIAMAqiH0hg9zYiQaIOBxt7A1K0UlH3t8BeZ
	o6+V3boZp0l+R9F2j1nk6hHQQR7Ma9A/UnzDgCz0jVouWVe7jFLJNPEcCYNbbJ0a7ZDoI+pMS/9a5
	MHOLt+S2cTBUgjv88HDt+G7/YbXvrhCnae7k+Yj+qBD8sWmBV3qDjKaJ/R+yrjC2MtDp5J4L3G6mJ
	kEt1skGqlrVqbSH/BF8MEhkPjes10WXj2iB8bHRoiiZvOPtFzZIYkqVr+pmE/4ol4fNjvak7wjv91
	V4UwUb4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tM-0000000ARMw-199X;
	Tue, 08 Dec 2026 21:38:32 +0000
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tC-0000000ARAU-0e8D
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:23 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-677d35fd1d2so340665d50.1
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765901; x=1797370701; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=Qwu+LhA3qQ0QzxJwTiO9SvSogEdl7kdPrce7Rl5EQU4zwrxujUmjt9y/iQxpZVRqbJ
         Dfi/mha9ezofaSYKDFb/07epwHSj03jK8g2hx4QVXvdOWJ9rW6Zjiae1YPBhxyk6P/UB
         epibqzA5yfxoPANfPN8svTQsxcK+cVn7TUcj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765901; x=1797370701;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=DGzgCWFOIpQbQuC26Sf/s2OQIzOPHLM4SYXEITn7dRvcQR0Tvv8S5XL0YA5aBTtnR2
         tz63YbKPCs7SbFDK+1hMwDOka72DPgHIUQN3VGjwBLSEnjvocA7usbJXMXupEt2nV5QD
         LxmmTmN0Jbm6w8MAdD+2lwqathO/ClLOUAyWBHPT/kVY+TPt40Wrv/dZMMSui0NDBXiq
         Vm6Lp2giR7jhD9ka9+BX9Yks5uv1LHNtn/IMxcNy6eZV45u1a5ekfDk66J9EF95OyCmb
         gSDVO0h0+usNIv/QkGIZEnWfv8RY5xhA5+WprJ53jDMFZ06BFr098z16m6UnK3UxIXOE
         PgFA==
X-Forwarded-Encrypted: i=1; AL+hErFo/HOz0pPlsGqFM5votJ3Vf76siPxSAoGnp7dMbgeJdsXLpovfGVw9SXa1dHcfQyzamS8dDg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEI83o1BhTvOLLe5KSIfLY8xcYNvNfhm5Jhg7lND6v2nGGzBO/L
	nlbHn9LdMkObzVa8T5ypSxMMZ/ql4VXWGgiBe4b1y8f/aMmqDFzdm1AxLdV07jUDoMU=
X-Gm-Gg: AZFdTZeiut/QJTTLPgaFGifErnHsbZEAstwIoSZ3TQd2Vxa2Gc2ttliCMcg9Gi0Lxo4
	qxe/8LduveJgHJwEjBpOlXJMrKVx+mWDQV92vhtEb4Dr6Jh79mU+Lbm5ifh0dL4b8lDndwGvGSS
	+mqXPeD+435jFh+pd/RE/i/Gp8yMEv7fMfMfCIg2R22HQa9Zgm565E1qrT/xEaCsiSSZJGqBn/J
	0oj4ziO4TkyhaDf8HDuLH8y0sO4xg6d3+sY40gPH31K/X4xjsKdOeHgBfxoOh7vP5ydtARD+lP7
	1nzFhKEXj2RkfriaznjAZZn6LVo4n/jepiDel/07hY62SMx3OSsIcAhXTeXGVgoXxugAz+QQtSS
	ymMHdUzNrDbgCuQbiXWPshvf6cLAgUPizgkSjM9jbSGeX9CrtlyO/PJE2NDCnaZYG67NujpRQfD
	bn2pdNSxDcQ17RBGZvqoW85uNHB0DoAwTJYVvYwfuOIcfOzekMpQT+wNpRiASB3j/7yizVjiGEc
	wYQfVW57jqTUdnJkrhbvToDWmhuxZZmTtQ4oRHpWK70+umzyErKs2YNSf+DJSV36PZ7/c9Sy9ay
	C1GFPG9dr5YESmFiP7TI+lxObFuP3GgmDBwfSvskeu2rJNLZbs1ka/0Mb8HlIP1PoGqj0icK89k
	mMF0RQ9WEGlgTGW9EnAg3hbx/8pp8fUB5dyUtd4CAMp0aNcnKYwZh+DpJhLdCfI1cw1EDoV5GZZ
	xhq+eM/7euxNO8ta0WEMjuNVgInFy9HjBMH3jQesaM55qsReQauBRj3wgXQGqW8zwvblChypBVl
	lQQpGmL6a8ztNgTqfM=
X-Received: by 2002:a05:690e:484c:b0:67d:bbf9:11d6 with SMTP id 956f58d0204a3-6802dabb855mr111010d50.60.1796765900603;
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm385862d50.23.2026.12.08.13.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:18 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
In-Reply-To: <axdes7eMVnwwV0kk@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
 <axdes7eMVnwwV0kk@fedora>
Message-ID: <axh4ym1h9uVJWh3q@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133822_290938_C86A5024 
X-CRM114-Status: UNSURE (   7.79  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Baoquan He writes:
>Please also take care of non-native native english speaker, I am sure
>they need look it up.

Fair enough :-) I'll use plain wording there in v3, and in the docs patch
too. Thanks for the ack!

Chris

