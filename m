Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77CB606A334
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 22:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oP2/Igup;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kGkjYEGu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=; b=oP2/IgupU1xO4uEwMuT8M+DnkM
	Eh+i2rV1/Xl95ULx5/M+gzLdlyICdvdRIE2L8sfBZ1EADbrXpOWml5BGtwYPDUVpjJfpXMS0eq+Uf
	b604mmVdAFqC4GDNXJMCWUuTAbN+tryPI593RXS8jhpMMI1vlihVsFBUDPitJ4K1L8WGie+GO1ATO
	+vbQ2dU/PlJPNq3bWHGMcAqRwzQ53+o3wIf3NB62h+KymVkHV6FNaD42oXtIJxCy14TwQCyDvbatZ
	mUCxwoTu5NPmDuZc6PDdj9ViyjmhYhZyOTH1R44zc6qrIVgaZHQrKfTrJGzS9nuKxwyl6Z/XABdU9
	4malSXXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt4F-0000000Cwf5-1X8X;
	Wed, 02 Dec 2026 22:44:51 +0000
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt4B-0000000Cwcs-44hy
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 22:44:49 +0000
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-67da62357acso4358335d50.0
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 14:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251487; x=1796856287; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=kGkjYEGuiNBwM64dQLrNuTZcHYm7oGQbs8fZL00yPKVHC5VF/bm5Ggi/nj3eOzsFJl
         K4v0Ikwb/b2ikMz21EoT1eFB2FV8JX/gaMh7jbLuDerhVGEiEB5XvegNz1CE/ZtDunjT
         M6t8yk60R7Q2+P23TM5+Oj5mmG3iqPgrsYchw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251487; x=1796856287;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=NxiQRSYylSWCioB+LSF0AhWgMdY4Ln5A5ozMI76VHCf+YHyD7T1KnFqfCxnkK0wRLx
         5RuKduYhJNbpirEWWJI1aWHtmXagpMv1sVHvZcbhWmwAEC8iEdntX84mCKJ3hDgCE7aW
         rhmf1IectLhRukQqZicBn0ydYAodGZHma+za8zEscbVZct9S32IMk1bDHuOKYjELrjOp
         xe8zNZ0hfoM/lXJjkAlpu5qgKy1ShHaWZIMnFnaoylLHhHRg6xS28fCnv7vClGUAwouk
         O11AOfWz+WSdetaplwlk3QZ+M1xF1fChdk/aRmxkGkJJL06KFqfFQKkd1pVLU18QQPAa
         vR5Q==
X-Forwarded-Encrypted: i=1; AL+hErFl4t8z/HY5Tq3c4CBSgjOyVdm1c/Ra3A75VAbG9W0Ad5/5J6gnNZBksVB3qclUTszjuGR9LQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+G7DlJz6KjBcT9isU8bLJlPNcuKgtMTKYFQY7wUolqom0IiODj
	61lmeK2i58vslcnXQ8QdgGi0toH1riRVILJzB7tM+knbFgk5pXHMN3SVsbt9fLwCqho=
X-Gm-Gg: AZFdTZfLJ9v2OOEDaIaM+Y+m5HnmWkpzh5Z6W1idKiWaq2kaXEirjN/rSv5nZvks+/h
	v8yaoeEzldQZZuRaROB2kXLOGZOxUzL6uBUPRZrxG0Ksu1hWVAoBtyPmnzGVk1wfyAPI0KMFiJH
	jPuiMHLFPNSTJ6Vw7WNXKGjUPuIrp0bEzJjWriXMoarfvtaEPqDQZ76v8uEJeOW4/X/hkMoH4OX
	JxRezGvoyilvqH2oQQwdwr7u0PjC9wcPpXgJI+M1NiAjyMC2abuaDBWcCLwFHPMaZhKgEOUy2wO
	t4L0BTcSvPiIzVmf/dbVgBMj70+4Qlhbr4lU1xJmknzVmr0u/STavPNvtLsr1egVo++8+rsuKts
	lLuy5NxHYpqUVGajyzgpyQV/NS6Txc9UXQYwelwAxXdtjVRYzhQ8h9R7Cstb8BhhtYpquYxttWu
	l3xPk4/L5xshZCxiZkZ9TTeDWO/EQkKzVWSAFijXbPLk40EglpXrFV7a30Q1Q3iEe2yDxhL4Hlb
	prY1pmIkHjkK3lu47xRlyywKwzPYB2d/fV795nfU02/G2fdf7j1DfaV3cbG6NfjGSYnXXjt91pX
	7UXDQoonYEtaJVkE96QAfSNADxaoTiROeKkA7TOnVQdm2b0E57J31G+WvdPhdoFoHVE3TXDm8ME
	ga7MNBQ10kxwdvK57VVkbqd/coSVnpT9SDAhL3gZOVsOplaXaUf77aSIbN+LUvYMj3/RLTgkInV
	LqSzyLhcebyCBlXbOG2V7g3zrW/4MwD109+0SUy1nj6EpqbNJuAKR08s2x8ASKQmMYxrHoaCV/C
	urYxWujRzykQyxDSvvwkK/Nla7BJstS32cG8nbm3ho5
X-Received: by 2002:a05:690e:1444:b0:67d:b0df:909b with SMTP id 956f58d0204a3-67df44101b2mr25748837d50.21.1796251486691;
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm19228261d50.0.2026.12.02.14.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
	numbers
In-Reply-To: <2vxzqzg0ufjh.fsf@kernel.org>
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	<2vxzqzg0ufjh.fsf@kernel.org>
Message-ID: <axCfW9x3EjBEqFqw@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_144448_019040_9455A68C 
X-CRM114-Status: UNSURE (   7.51  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>Why 0x3f and 0xff? I assume you use this because
>LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
>before and after the base. This makes sense for a session FD, but for
>/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
>would test for the same condition, right?

Oh thank you, you're right. I'll fix that up for v2.

>Also, please give these numbers a name. Otherwise we will forget why
>these were used in the first place.

Will do :-)

Thanks!

Chris

