Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22245606A32D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I41KbzAP;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ow8o6REb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=; b=I41KbzAP0YFCp5lIAog04yoAtW
	topCF+pV1371Xc+zOg8r4H5Kv9EHiUvbJtLBBDoXDrvh3pzzu/1jO7z+e2HlZmTZBdfqmHejN0Aq4
	Ifw4ov8HDF4aKCElodwZB4Pi5oa5waEzjcOgUvLriTjArFf7YN699+A38pg/OCF+heLxYGCaOb7dK
	OmcyrWsKqWK3ZtEUdW45Y1138ObM3PXGskBZ8O7dG3oATw7rNshEm93lSsPbNcLirnE/HQ6gIUGlf
	KTPkLEF28C5RHguaoFax6izm65XL6rqDWBNp/MXw+snCCCzIJU53J6/agZpOL/aLKYWIz2sW89E/4
	hdbY05EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvQ-0000000Di0b-2H2W;
	Thu, 10 Dec 2026 02:30:28 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvK-0000000Dhwv-2v49
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:23 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so12123897b3.2
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 18:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869821; x=1797474621; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=Ow8o6REbsct6u57ZIQWrygFZzeLqDVp91wYcOdMa/eretw+N+D0AqC/hPcNLQSb1Km
         xwuBdPLrVwTrZy+dHYYXXh3exPuNqTxlu+/upy2m9AwHFGi1ECmtzQ9i959Ewzw3KHMw
         ubWmedn5a7XPV1DPs2eb36EG7nClBAVANUGDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869821; x=1797474621;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=Ixsk7OK/L5YynHRswmgOLqnKD2cY+ddSOHSygbUKLTC7IuMbcGOWVHLmKn+xpq3qOl
         B1Gta0aGVJNAEdzqlpJVwDsIhuC1zvwIJnboq6YiVyoPk6adr3y8oP8/oOxDmLS28ro0
         XxnC4gD2HpRqcqC+VuM0KoC9XGDzEFowEfSBhlhZs9QONJ9o4azL39ROC4+qAD6GZndR
         8Mj5kMdVeEo3SXfBzQsddegJ6W7z64VNWrp0ybfIuxv1dok6G45CE2WVSqwBVTvene/i
         V1I9G+q5C0eSBLfJ6RUJDMzAuQbo5Q8gf+9GBg8CEG+HuTEVgX6rTK76Q9/W1yEpWgPX
         zvjQ==
X-Forwarded-Encrypted: i=1; AL+hErFNfr1g5wZtdO4YbZIC1Z8wdiw1AiNkcPwNo6PC9X6rLt6q13XbvjrLEOzht6BBzR5JGz7ZLQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/qx8wkUuEG82ePQpwd2AXFPEomGuk88OmchSi0Tof+v820AWwf
	zdZsOsnvzQonfMEtDcDuZaDJLoj1GafJBKnyES+CAwc3XvO+C4jfIQwS3cAYyAJzGhw=
X-Gm-Gg: AZFdTZcmQYjo85k16KjNsfSjyx0wCmgzYPDhqcHyFeZmfVB73A6xERhr7cu7ufM+wn2
	+7iBfR/a9+QrRwXMYrprEmrn07abQ0RauW33X8Kwp8zTYKYexpzk75G3HxykhbYwJSW2zNftMrh
	0nDkj3xJNtMiGwqMgeGMpQKZJJ9HU9jVaYALUpMyBvdiz9+jien9vbCJwaFzfKVMuKjadEzOv8Z
	X8y8vmOkgLn/LZhr8a7kjs3EcnB2eRmrr6KrXTxWSqbyp7S305e500Nhl+BG/IczpbrtqM/vC4T
	ZE96K/25IYPJNWAFbOHzjCw5tsPfQZuG5nnc/9hcJw4pFYx9X/6wzL5fXL2iWaz8epmq9bPYMqX
	fRhTH1THSIIlrbR87lKZBtGlgvQSPrh0/6t5pXmtsEASivn12a5j3gdNa4ictakksB8dlRKmxFT
	ANAPag0YlyieLtHR++w34SuX8gTIkfN29nqzkCCbRZcN1+kT537lOWXM5prcyJqUy41JEubV6Nf
	OQXoxRayHCk9+2MX1QTIJuyGNIQeNFF2F+QHVIHh47sAVfg6QkicEElgF3K7QwaGowdRKz0dJMt
	o4J6Wwm5Ry4aIMeBJsMmacHPU8GlixrsH2QxT6wgXlK0caFTxbYjqs4JnojhtmsFwCw8/WugPmn
	jyByFj8uoFmZZbae28D5ZvTiZKt9HfAJn8+p4F0yJHhj+0C8KidGNgr3HKCA98kh7KAOkbP5aPo
	mBatpSQclw6lVFLMA/lQJjaiQWHz+PMN7TNc5Y0Gp9CC6CJUDY0aTeD+zSpw+aFoGDV/hEnREm8
	E6iRfznh3Kyz/+WFkU=
X-Received: by 2002:a05:690c:6611:b0:8a8:c69e:5144 with SMTP id 00721157ae682-8b735afbaecmr22467077b3.14.1796869821288;
        Wed, 09 Dec 2026 18:30:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366f1999sm18370887b3.39.2026.12.09.18.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:19 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:17 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
In-Reply-To: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
Message-ID: <axoOucFwdb5wnE0X@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183022_769400_46F908C7 
X-CRM114-Status: UNSURE (   5.35  )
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

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

