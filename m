Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6128606A334
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 14:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdlfhFrR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RNj98jCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=; b=KdlfhFrRvmKSxblODXoWpOoSl/
	6sw2Y9PEZSNBxiBMWnaewExiEoihG3IMLyXZD+0YY1xHjcM0R1xb1v5NT750HOd9KNtI8Sxs7gHUh
	9ZgHSZqMxeesyirbGiZ/NwYTt4mwYaimrLUsRPF57zEmiI/vMt6FFTtvIXq3PwOYKNy6CAv76TJ4w
	FebKVgv8ytGUxPPMcGCrzqelmviS1AuHXT2BO7qHKvkPIv0ve4J3rSYdgWs5VsK8aTUqyeC6rgDeO
	lRsIuJ2jfiAQWq+a9deEhJ/m91jEkRgyzrkg8edhromg0AYo6b3lx2ZipsP7soRMJoSHKNoXWTcY7
	vVab2/Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeJL-00000008H3R-1mtL;
	Mon, 21 Dec 2026 14:24:23 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeJG-00000008H2t-3Lbx
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 14:24:19 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so719272f8f.1
        for <kexec@lists.infradead.org>; Mon, 21 Dec 2026 06:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797863056; x=1798467856; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=RNj98jCO02ZIcYAZQHC2hcSKWZ0VkQKeX9OMYgS3u8Rrk+ApEXd5BW7c1EmPuMJMwi
         rtRmD4GqNRgymQwMCw8w9fQfHqdYxp7wVzv62DFslH9soqdoG3ZE+k12rOta+lRH5uCF
         fySKU40qy3m2mz1CMsX9JsX90SwQu61K7SEs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863056; x=1798467856;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=aEfTsh7rGWn31CfF0Cc8QhHsTizBfOIObBo+Y9kQS+CrBwc3Ftv+9AxFMTEPz+myOP
         UlNDMXZ7ihwaQ5RZBmyWd197rBn+2OsEwy8HI+JL5QuEY2kxnjYLzn7ZdsVTcs+pKKY7
         d/zjD29gLboF4XLNgMb9D5uNqt3XKZNzceFfOJwegI11Qb7Ncf+1mOX6Y8UW9qLwQZFw
         TIaeuQOrC9b1VOLWl/RxeDAMYCO6L1PdAW6kKER83jzOJxsdhoip6NV7crrP7EU7VGBg
         nZJgkM9FPk5ekJnDXOdI7cUIVSMyK7l7e5XulzB98LkF/wmP182xYGfiEg+X8S3OOrnq
         KnJA==
X-Forwarded-Encrypted: i=1; AL+hErFmYOebEYJOoDJ29xy/tuvhGLpcbExTsU5BBkoAoc0BXiYCDHZ87+fMQWMO/dLZVAYtCF/KfQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFw5JGMSBz3W2/5W4u9lYL/wNN+fXEPIm0te1gpN5NDwvIcij8d
	v+4IcJbVikdVwY2QnwH8bWcj3gR3J+kOh7L/KaKscVv01PSeC9nNErXD864kFQLZGtA=
X-Gm-Gg: AZFdTZfPFtoBiF8GAuw9sALX/YiDs1dzUy+3HggPvbGplOdkPgpACk2KEc7al/sQizT
	uBNfDVWaXhZ8ccsK6D8THT5oHJL+sFic3UKArIiBLaugP7WPAMv/v0pctUiwkQq3pBgproTZ0Db
	3/3d4meI8s1f7d0AMHAlN7pAjoEEC1valXWkeaAJcXt/Soyqhp3JoIp/X15u6EUC+76VTESAvGn
	UZeE+5LUFdGZHQOJIifgXnxuYdunAoVCjI6zJHzkXFBHt5Qx+aQBqvBp5FXNkROw/uI7Zbn28O9
	AhxaI6jtd7DV5hxBgVJM/gm98wCDHBpuANYh/33KU8FwmRanHUzBFRPDTj4XWvahmjncLPNik8N
	LqBX+WhLnYdKghYklFe7FdrddkcA+u1U/QipmKx3awN1t473MgpqdqzWeuVI4DfNeOQdha4fZFF
	PFAQSki67oTnbJYiN8Lwv1iKIqhMj1kmz+v/ARNOXSw5rOoqDV651VCeaEc6PTL+N3BgUZ8rall
	TS2veT0S1oKtf8ikVQFsN6ueKPOdZMaTG25as0mv82zsMK8AtYe4P8pRKHPHOnZNFEnQZSt5C1K
	5grVGJHjAC1F5Gl7BYtmg+mG3tyq6nOZDaRGQJQPf4ACVvAC2kYxMh0z4tyuNnT/Y7L4VA1ujtY
	CkUMLiaVlJk4aRl03XAzVKjpXYdWfcaNMo6eFU4Dru5MaKJ5Gjdc8dait6sk2Jk4iNlwwWDgPzI
	AURD6eD5CtawdaVf6t4MXByDAe7Th/y0T6w3yWBkVJvWptSxMpoqoHkovfsAcxZSDaV3G0wo8LK
	T39W5/0
X-Received: by 2002:a05:600c:19cb:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdb28a9c0emr131262345e9.5.1797863056423;
        Mon, 21 Dec 2026 06:24:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm219126175e9.11.2026.12.21.06.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:24:15 -0800 (PST)
Date: Mon, 21 Dec 2026 14:24:14 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayk2jt7v0xBNMyJ5@chrisdown.name>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
 <ayPnKKOKxFps9886@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPnKKOKxFps9886@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_062418_846034_6A81CB47 
X-CRM114-Status: UNSURE (   9.47  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
>condition in early_memtest goes against David's preferences.

Yeah, that's fair on both counts. I'll drop this patch then, and we can
work out what memtest= should do after a KHO kexec when we get to the
iterator.

>I like the idea to have a free memory iterator that walks the same regions
>as memblock uses for allocation, but I wasn't happy with the proposed
>implementation [1].
>
>Let's revisit it next year :)

Sounds good to me :-)

Thanks!

Chris

