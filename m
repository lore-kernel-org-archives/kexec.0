Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780AD606A32F
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7/nL7uQ;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=D8SzGl6y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=; b=W7/nL7uQsy0IiJHsYl2oQUNKgs
	BhI3/sI4UUT/Vp5framcmrynwB6Ph8nZ/fnEyoAEJmsuPwL8Y2YnE20DT6li6wqP0N3OgON8571Hq
	YzgKDwpm3pv+fdY4wgGl1Bb6uIfu+7bReX59PSaBU0ns0NHnKDdBCdDhgVh42c57SrrU0UnOyvA3O
	XDL7JFsGoriBbDZnh9AHj+2fVXQjs8uQ95hPzxlkfeki7hOcumXknTowgyV3zWax2ZwpkEQzsNft2
	gcJd4q/GROtoL7VNuxQiINjuhfYbUC5VjyAb8xf1EumnrmayrQREgHPHwZjmKUJxprIsqIjFgUWMw
	5KpP/sDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tN-0000000ARNx-0K6t;
	Tue, 08 Dec 2026 21:38:33 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tD-0000000ARC0-0pQ2
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:25 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b4efdc8c20so2437387b3.1
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765902; x=1797370702; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=;
        b=D8SzGl6y+AaZzWUmKWs7lfS2puUwpYwjZ425rtHQxZ+0tSpWo3O/FlHyZV8AlBavxM
         vUe1uPkAi8ANDW0tSziIT0C3qKzHpp5+CmQvt6VqbJyejEYleZruefwPniLwjQeitAfM
         CFxKryjzagR4rwcLxt2Xl0WKO/njLKzYdUbnE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765902; x=1797370702;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=;
        b=tebvxYwUvU1hEIs1yhNb/xoIFdOWjdvm3BKdV4VTv61ZVzKO6XiVVyQionzZXNj5ot
         PZeSthoSpllmw8ickZ8R/1wXBsECjVkLn5y62kHD56qcUqyzEQZxvu6ywg1ew0UJqR2/
         cNfbGvwYzF2XfBZJs3JY971MKfijQBWuhsDVRdBylxlgvW9M5W5TLMdBFb/kcGOFOVwU
         /vTHaeSefioD5CUd9zDLpRkq8WHK6kx/MVuu0i96cB7KYUplZSsQVXgnDHmEX3HE0VeN
         ztR1TF+Si+XsCEphvVoKfkUo6uLrxH0fr72wvecz0waUA2OC/FkdLaVEMOjQpsfmJD2a
         IZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErE0uI83Qmju6u3nT3nBtQ7F/44rdjHG3UnWr+W1A5iiXpr5uuQRRnf8Z0q6Q+Yu+F1P3az8GQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnVKsCy4Y2kHT7RWcI1fuWGrMaNifkOJaZ12GyY7OqMEPGwtdX
	pFBpz5vOpO1IPisGRD1lO5okAWA8BPhnyJkRsTLRj9xfB389zFooq+5KUPAS3+muVlk=
X-Gm-Gg: AZFdTZeXp5NiFf1W1vpjqf7ebzPzfrmN+4w1/vJSIUwlvBK0kUjheoaIV96uE1ZK/zX
	5YKBSwJteeizGhYGq0ULlbyMvIqk4VJEDZJBQ7kwsbe1yfe5ommw5Hanh6WeRIFqUm+hisKMOvd
	q4Hv8DQBjOHz19W6vCFffpxDZjSkwbhLR1dHfo64x8v4I/D2V4K+2t6y6qdMdVF6etTYZxyXMEB
	zeFJW6SWmfDBq0d06T1yqUuO6YRrGeCg7ozwELAjEwduUJCP/rzkx+wdnohFlnI42TsXewNBVXE
	vrjtTm2bCubOrbtMgBIa5mXUKqfvORHTywbkPSshaCMUaB2xsBO4G36qDKdjhShGxZqTt+A/QRn
	G9Ftb37WMwWnoCHx8+6bAUHkSEtvFG4+jmcuPUR75AXIrdHQ58kgyjkXzryI8Y5YD+rr92uXRb9
	zish/qFEhrv0X662aI26upxOz0GgdfkfkpLx2A9d3NYkEUSIgb8FdlPW/D+oXUZHDKiBBSUFqIh
	gmSJwTyBhwY6oTs2JaMQoT3m8gkUboilfmNpgPATkH3Z67xLHtS3OyBFGZOUa7uWbwgSG0tk3Yr
	5FaIYOYvGzXuKDHJeYJwMghApW2yYdgxWeyBMBf9mHyFUIXYpb0Gqr85iVM4mKqLSvHgIW0upT+
	H8j+vi5ddtHV4/ptSuwDMOV3Bp5Ja/jNiqGCMGJaYYeLKjnV1rtAvJM6nKFJfV2k77LCY5wU2/0
	ijqS4Ca9xGJrBzWcUZDODg+RD/Xgp4o/6+21zK2a8p57C6CJ9VXbU67vB4PHyeYMj/Qed1kM3CG
	PMfDs1vH0bLEYZXH/M=
X-Received: by 2002:a05:690c:c6d3:b0:8b4:e97f:a939 with SMTP id 00721157ae682-8b735b461e0mr2382357b3.46.1796765901972;
        Tue, 08 Dec 2026 13:38:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736651246sm1594907b3.10.2026.12.08.13.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:21 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:19 -0500
From: Chris Down <chris@chrisdown.name>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: sashiko-reviews@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
In-Reply-To: <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
References: <cover.1796675686.git.chris@chrisdown.name>
 <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
 <sashiko-outbox-255122@kernel.org>
 <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
Message-ID: <axh4y8BtLK-DuoXg@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133823_300022_112A31DE 
X-CRM114-Status: UNSURE (   7.67  )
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

Randy Dunlap writes:
>> Should "cromulent" be replaced with plain wording such as "if it is not
>> properly aligned"?  As informal slang, it may be unclear to readers of
>> kernel-parameters.txt, especially non-native English speakers.
>
>Yes.

Will do in v3, thanks.

Chris

