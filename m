Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4C8606A6B9
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lgNcZTgU;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TJuCGpCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=; b=lgNcZTgUaqOfmzD16g6YyuPvDN
	FWET5Yc97RPw5qnF7icHhc7guU0x6fD43umo8zf2hvn+upESHrtP4q4KFZjPOqbPWNpQ8cEWjxV8N
	Z2QIyrXn4B+Wf+Nodig97ugkJ7JgWTELtpHwY+80a5Wt4IQ2sICVEdgmJOvW9qafJ/W7CtyFBHI8W
	SNTBje9zcKSg6+dp2pCF3Tgj9VvZbSHKkYu3j3dPPnuRa/gPROV+WHoHbnJYz2gX/jmSuZ+dXPxSn
	mmbfrC2/9KRk9yGlWmNja90EQRYuGFzRC+UuBj3pe+5Gsa1NazaaiKwZx0DgefdCyCyVius/6fb/z
	yN/TyVJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvL-0000000Dhxb-02R0;
	Thu, 10 Dec 2026 02:30:23 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvH-0000000DhwB-2zeV
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:21 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1618826d50.0
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 18:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869818; x=1797474618; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=TJuCGpCcsVDSd9uQdyXiXlNKOueVEEjnSZdbsiRL1X4OpKyG8XgKZtWzrKfRnHQ/00
         1X1ML3S7ZseODBLsy/BD3w22TmRzlT4ORmpahLFvODFR7CDOg17th0TStrgRQkYv2Qgi
         0ZtTSrsbF0Lbjhhx9ZE6dq2tbRgtcl237TZUQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869818; x=1797474618;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1HqlrhnNc97sJExdqXtUDLchUf6v+7A67170hNIG/uU=;
        b=j0FOpMpk6z+omb9a7FR85k68W05/qerPYKdVkyQkjXktHaVgtk5ySvbFTZHCiIMUCv
         V3A26y/6KKucF5Qzv5VoPKl6CXDnAyP+IopoTHBcmB+Uv2zkLIO7i+r3UnoGmM+I9OgF
         BVp0uFmfoqN1LOz7p73wls/vUb0pHE/rGq4IySqOxjE4U64zCKeemGRXSSCjKqw6IRIE
         PGlAuVqxuoUhAqeoG/Zbq0seKjmRAUAKRV8II+6YhnI+qGjJYY9GIOFiO4us0J64SxqH
         4C88a8H0cRVxQyr0KfhYlelphoz+O6b1yCN4MO4FL/60gf9+q3Z6fXqFBUa9UJXsZ4q8
         eG+g==
X-Forwarded-Encrypted: i=1; AL+hErGAEqcSOvuFJfwpL65UqSzjOXA6k/2N9oUXNXFIJ4W2Up1w+sUG7EnDQ1NDNkSaiOHubCj3EQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/2KLQT5GmeizyhI7jYsS4D9g6O5xP6bWxIp0r74SMg9CEsxbHw
	o6FXGnAdkGJi/nxw4ioLJtZ+9qaeQOp/RQbHE1MNtMAFVduevv+mVLhvY9uzItY+hdA=
X-Gm-Gg: AZFdTZfHKdKgHb7IwmMg4pphnlW+U5MumzNUBlCg2bP9wE9XIOgbFY7ez2BGxEa7d/e
	hfW7rtjNSTubJwm0tsubtqZ5saTlBptn6V3m8xAmIlFjG8b/8lUt9AhGMUEuB4yEmKXH19zqJix
	5LsFaKjRFsSU9Czo7GAUrP5V6QFGHtjqSYPbtJA4QEHdGOUlHgCrep76YRACsUmLyeIMFqDsPsf
	VapYkFo44RgWIe4PKRRAeMu/1ex01BTJnstTeHm/typy+4PYWC/sL9lIK1slQwNATtD4FrTMTyn
	jPfo7m+3LzqJIEOMN9Ztc7/XW2+M7gY11tk1uTDiJjT2nF+JMPUcfHX8xzcgFBJjaxZg0FmInn/
	wbhJV/v691jrNhge5SbDYeQip/42eGpJJ4q9Pn2YPM9s3s80UaGVRQMxs/j9RO4QhRAHOrNuw8L
	CBMX4KIpmfPwJZfgCWYvMfkkwimVtg25OdmGdTX0zQYsgeUaGHHliQDJQQ/PY2KY2Eq0QyCmV1h
	l7hTG0WpXGbLvlVGvoGrdRZd+bkvT5G6kfBn4LJ/G+pIQVyWtun6AuX34DoGXNiJOCIZXXVzwvb
	R2Q+8T1/veudOIyjA60eR8zWedyodpGskSxpEhDfulcMwHPw854Cfdm/M5SiIzl9pZCIJsqqpnH
	in9+flnH7Pe9Ra6QFPPOaS34+p1KkoN8eS2XamcyaSroKrSIhJWmmz3/fneWIWB8aYMcJeGx6BT
	MHTefS3OI5i/iTtzVBLxwBxENr7/POLhvQITvRFyUoKHB03uRM4krfleegDljvvjjwBLNRmfbT7
	bnISpN8dat5PP3BnZwR
X-Received: by 2002:a05:690e:1389:b0:67b:fe7e:3795 with SMTP id 956f58d0204a3-6802db4dc05mr2814688d50.74.1796869818244;
        Wed, 09 Dec 2026 18:30:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2219575d50.4.2026.12.09.18.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:16 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
Message-ID: <axoOtfpOog4nFIkn@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183019_771655_96757309 
X-CRM114-Status: UNSURE (   5.91  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Thanks, I tested this and it works well.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

