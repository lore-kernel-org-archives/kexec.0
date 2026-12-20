Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92F6606A682
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HZ1ze72+;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mqD5UxXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=; b=HZ1ze72+Qfp9HmroUvMspB+2An
	/kCPQLoe/XX8okNURmxCKM9Mi8dQuT4kfZ9iWJgyxtpabaR2jA6WT1hlrQ1MFG8/58PzMA+SC4Lwf
	O7rq0UAYek4owXXocRLJYgvVQsZS6fu1WVQ/DQDztISTUIUK1QUNIKOmmnTZMdd49Z41aIw3QKDYX
	b6iQPUikZIubHRxhCwjJHxNwB784Tfc8m4PuWsVCTjTLwqhzXM3/d6jzE46b0ua45YBszVuLZXeZo
	wDjacUh4MfDbGLN1+m5ZS0cm8zxwlgPnrUC8SukkeLRtnVasVuRiNZtax5hoND2fObvGi3+uL5Md3
	shiHuxNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdr-00000006Qko-3yQl;
	Sun, 20 Dec 2026 15:16:07 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdq-00000006Qjz-0oDp
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 15:16:07 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efce28383aso136577f8f.1
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 07:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797779764; x=1798384564; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=mqD5UxXk/jFiBzYDDQy05Q38O2KX5t3vHMytuZgFgoebt6rWSRYfszzC3x22lAorQg
         zqrkPjPD2FudyY2ve6Ker0tNvJ5iRW9to2pA2MYb8l2W6iDm4Z50ZXFfOfT0AwY35pL6
         KspO49fMMuyRulu5J80henwYB3xaFppDJCOyk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779764; x=1798384564;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=NAa1I2bKa14cT1/A3NE9dhgiTiqXFwoSCxtW1GpNzKqTmSsWg7fNIgA2jtWZyuPsA8
         bnO0PsliIJqZkrZTMhdvOFtpFV6O93SxFrhEEpEreX5G5sacSyEJl8VtV+Gtb8Ui+gFH
         Ktl1G/ZXpNxGa1R8LgzO9Uq6wxSqk00JuX4JuEXE4ni6Kvqnnjvmgn18HKOXFAqLZt2N
         N0/GkmRvQGt3W/AooVIBmAHDkxt1gvptCCjSyIjvzIIq5AkmtEar4yL1VcbL3tldEm1F
         at+BmRuGzcThZyJ93v+dpkhgJ4HSQnga9nEs4r7huqat8KuEKEsTtewe1qc/kSv7HkvE
         Nvrw==
X-Forwarded-Encrypted: i=1; AL+hErFqK5V6YnVLFbs9O+ouWFeQYuLevwOE8/eRorlZYeTlCi/cfWwjhP37YwEWdrNRN6l9PWscLQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHIuhShlIWQdezQ8sJpU22cMZtxKEZmuaVOWV1gGaS9VUaHmw6X
	5B2urTMniMCDf+frsDRw7f9EFddAI/v7rAuiRp9QdVTg62yaiWKf2iDdu0F5HcrRmjQ=
X-Gm-Gg: AZFdTZd7c3y+DndUZVI80Tgfp1E+HaL/8rPwqGK/aBHtvmvIOa0+HPeRxTBnbFSWo8m
	9ESNfnnJT8uPj+nTdXqDHtUaSst5a5BowwlWDc3eT3SC2+6RAzZ7sWM/KC7ShY0XmBJzeZ0TD6h
	tYw3LSKDZbcyv/ntb4ISEghhaQotKA5d/jeOGfOOE/WMETZo6GFxnPsMuCzoFSSJz3DhW8yOFdt
	t5yquxYyfHIX5kTIGiYd+1p6iqw+Q0QQI/fuT0rwFO3TdUhSoPu6ArdjZ48NxCtgrxZCS8BZ2H5
	rpImp72sKyUP1GoUpbz9thByOajRzsSf6u99X+1UoQjM4sPE22uJJDybwcwPxpVx3eO3X1wjQ5J
	mfm5bK6WhR4ygjr5Y6Sprw9sDoKGyZNu/jCuepyI6iegmn6M3Y0PiGj6h3LcED/tehyxdfPyaOo
	pz+R6eLcL3sOWDbDEWN5jS+6X2C3O8WOLbAQa/Y0WyEfvTfWANKGo0EhppOoJug1YMwSHwofxVB
	9ut7AK37C+0tcu2T6d5/zotokwzjfMzljEe9aIfR3rojpI6qSNzOpdcf/KjEMRjxJdTldCd8Ef6
	TNqAiSnUhjuBzgMvzN4WxuOv1/pADQwKKuH8qVQk1AkLe2yxv2f8vVWikO5yldF0AOpm1tE1gNY
	pV/ZEIx2oDiSfXzqhImeGoVKAlDLcN02RrsVgJN1X2NU/vc4sPdWGmdbHqWGjIttbM2WCo78XQV
	ulE33miQT2ondXZz6ECHT4XwCFd/cVtRUOa6WgB6ZyD0SzHeMRfXR0ituWBB1BE7/7KDPQzLZES
	In7zyJsMGHKriCUL7wjxJ2rrCu+Bb/u052nbDho0X8=
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr21801845e9.31.1797779764314;
        Sun, 20 Dec 2026 07:16:04 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm148734245e9.12.2026.12.20.07.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:16:03 -0800 (PST)
Date: Sun, 20 Dec 2026 07:16:02 -0800
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Message-ID: <ayfxMnMTdmnxzQ2q@chrisdown.name>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_071606_250428_F7419B6A 
X-CRM114-Status: UNSURE (   6.89  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Thanks for asking before carrying my tags over. I've looked through v4 and
retested it and all looks good.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

