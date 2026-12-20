Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039FB606A68F
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2SlTLLf1;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jGNLeCY5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=; b=2SlTLLf1fSRhWf54S1jvHzSK6q
	XiM5k+/48hEBOSgHQnbBjvkuRduvDyAoA+17DWp0DFpYvDIQtkhzRsTBvwsaDrTiLxfRqI0QC1eQF
	QwMczQtKZKtPMuFiJRzfshsHOQsWEHQaFBlLIBq+NCuAnGYP9vpksxtEskZ5UbfS4lS6BTGZ6+8su
	yWNEj6RGtSCKDouvEb1olPHXfkMYmftvA3mgQ+SbIGOTG7GCq+4J0vK+80B2Qv9VCWklKjfE+d5R9
	FMTrVC3cAL0iE4d9oyGozegf0V4KPGAJwnFfv4ViJesngvZgm8GobKttI7BmpuWznIjQe4i1/f3pt
	wZLFxhPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOf8-00000006oWU-2A0i;
	Sun, 20 Dec 2026 21:41:50 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOf6-00000006oVm-1bJA
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 21:41:49 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so16734035e9.0
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 13:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802906; x=1798407706; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=jGNLeCY52aV1DKdmD2xWKV8SfaOYrpJ8T5lVal2inLoien2Y6KqTIBqaOOcBTpyn2e
         l1dhRuLQ7cWkDw2W2IBmM9ST+PF2oHfa6LtTxLP4eKXodxaDqZEXjevAn1AP9Hh62VPA
         nfndBTZZCvFGTqDwujp4viUE6wjBe7wMd2kfg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802906; x=1798407706;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=HVt9BOec7dtFk7NZV+ECFeEoVvGATJ6em7hSb6QipIAr80TXuvHanMz3rr5ZZZsUyB
         7b7OAaH2+6T+KnoWX2aEOJHnKHpc/17CUu3zWTVkXJ155W8hLXllNkGvy3SWwAq+wh9t
         obbWmiBEm4t1a/h/WJ7THn/1av5ngaJJF+XD5ShMRLAG+/gRG3RPqFntQ+W5i5MGlXvU
         bNtwxEyKWlOlW1fLQsJ1wXtY0uRGrQG6zMLA9/ua2tlMzste2taKdQTSxYNKgdAQJXbX
         ovLosrwmMNF+YNcj+dnCRX9Gr7J0KLILEF1o/wPTwY/c1D/qQ5mJ7XUsOIylhpmyxlR3
         0Hdw==
X-Forwarded-Encrypted: i=1; AL+hErHv/Y0VaPzW/EltMNDkPH0t6KlxbbWmSGpmuVMDg70KPfWKWsonScm25Tlq7qroX1jcCkjkZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHnu2toVTThg9AmQTW9fqmOW6dyl1MyHKv5LvOI66xWF0IqBNpU
	jjaB69lgmWLOc3FH0WF7Mq8+DOAn3KrxXUCtJKnXbVkJ5xFdvCx3RONbXmt8XxPnFNw=
X-Gm-Gg: AZFdTZc+EpMk/+s70JTGrftPQOmKRVjsQr2X9QdM/sgGUN1nlL4lbe0Z8S3kWW2y4N9
	q6A51saxre1WlFNDQsI8rCPnNb2go/SwsyDbddSM0aFkhgWDqBdaeRavYT6tuiZHqXFw28iYPUN
	sXxY/q9iaUtNKq7zOiIqqMdDlfCwy2XSu270+VWt8jN/fgFFu+RgAWJilAgCgB1vRiRCOfUnH3N
	L/kuFHvsimtEmgywrfevhqlStCtFWX54LBrryN16kW1bpltMcqtSLXdgVFj6bqOHxr+sbf912zv
	EjlHUw9QX6T7HNldYdJuhb5xJVXs99Ey98qjoxaS9U0jnmxmXWwzIIzn3O+Z8LTjpQDPbXS9qUV
	eGVsAVNJ1SNWLLj6wrzpiydHj30h1mXt6YVUPZgDdYlUugqPp2DdzaAE1GhqBN2jxueTOFu4Ay5
	eR1Sr8U86nUd2jHaDUKjy696NTeYMAo7VGDNy3b813u3PzVFlR2qulsi9xPEn7XvrpzkTNV7Dsk
	oUGfJchAEyxs2Mn2RXfWcWu1VbybdcT0nKiYoahn98+P8RbkqQ0cTVDR9VkoTv1D6CJyNSWDlRH
	3RVXeCaN20akdCPOM198UrihW6MHHueebQDySo+l4NcTeFmO3+THmuZIcMgpis/KNE9Atl59pa1
	z+kOfvSn0tJbezAbZ5ioEs3s0FXwAYV1q5XPczSX6pOT66OF7Cd2yvv1H3B14tYeuyB+hfK30TN
	f0UlTkk0q/JBVef81F8eKlcpk93rp374jKVb2XvfOvI1YouHZi0gxH2tS1vDrMaIaSdpNpR/P6S
	UX/n9yAxPucOh82FzUWBVCVawjVBpHTN7AxC+O5hFo=
X-Received: by 2002:a05:600c:1f8d:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdb25815ebmr85091835e9.12.1797802905847;
        Sun, 20 Dec 2026 13:41:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm151924375e9.1.2026.12.20.13.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:43 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:41 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLlYZSTkfbe_Ws@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <179722196802.970686.8301377917650347244.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179722196802.970686.8301377917650347244.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_134148_429316_310E14C6 
X-CRM114-Status: UNSURE (   5.80  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I would also prefer /sys/kernel/liveupdate/

Sure, v3 will have the files under /sys/kernel/liveupdate/incoming/ instead
of on the device. That also lets sessions/ and files/ be directories inside
incoming/ as Mike suggested which is nice.

>When you send the new version addressing Mike's comments, please also
>use the new live update mailing list: liveupdate@lists.linux.dev.

Will do :-)

Thanks!

Chris

