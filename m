Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF42606A33A
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 21:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=INkg0shb;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=USVMfv5L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=; b=INkg0shbFGe4jAf6DZC8NrhiKz
	h8CrA5a4i7w3treo4/jAf99hhd5pDh/mK1YGUBX4Uvygay50PMmYe2pfWBqf9/bTMfn3hQE62FWi6
	P4b50M4NYlnU5KKzeIp89/f7+Jqakp4vjRBrSHcV4bJ8F9u1GDRvdOrgoa0ckuerdXP+6XPIu3qbo
	H2tv+jvj/y5GJVzho8w4Yg6r2zmYu7ZoyipoEzu90wL9Jn/FauG6eyEi3JL9ZYcWoWlCLQDUSlVBC
	F18Hx6UdjhV0j70qeUpLTJt/z2yqvn7a0R/i1ITTlf15AGDJSP6WOdecDib71kEdsyTg2WwIt8gMR
	BvvqEvTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwDA-0000000FC41-28LE;
	Wed, 16 Dec 2026 21:06:56 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwD7-0000000FC3Q-2r1T
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 21:06:55 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f048bc09d7so25565ad.0
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 13:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797455211; x=1798060011; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=;
        b=USVMfv5LKGL+WcKJIcY7w3QQ7oHYfwelKLdnLmyShtBTxFPQJssswbuD+BsyncVuFR
         RKwrhclCYnqKY6bNwZktq8yBLrVQqiD1ja8WNM4QE3/djxgL6D5UCj6fRcoG+NGDTTyQ
         WvEwxXU+wDH8zvDTlyDDhhsswiMJxPUy6wBC73p/ps4PPTXyaftyPV6FRHgK+nxY5ErW
         oh/Pvrx+zreaCpscLCuuoeO1BDzg5EOS1u/0kt+MSOgJoKDAx0yvx44heU/mm0Yg/rEn
         eBwRBUw03bipODJcR91pwM2kdrPHLejx0LeR+bXT+uGnsJyvvDK4T8mA+P4ohzzASuTt
         09UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455211; x=1798060011;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=;
        b=wymI5ZXz97InIXAtw5TIXd+ucQZeCQsJpsj/mpiNqORfeJbqdlGWVyKulklnyvZkXN
         aY8YnyLvRG91cQLluz2ODzdf/tcg7fbx7oHT4TczOkc4jp3puP3gqDQVIesKTJp8S4oV
         3dPEluGWREEzlMu3aguKQdExdkK+k1TDlBynpaQSYBTG+9rIhcxtEAgkA4TN1EwBmSxV
         +2KDjuUMvP9vdSpoAOa0oIjXmQuHVQl5ru7L0hkTm9pO2BbuXwizbDB9OFcmX2tyZ15u
         sHMiWKo0aabtmphHMtSsCmW7EHwY/wLB5AoDW4XiF71AZ44/Bb8K3mzeK/fIvR29peL0
         R6oA==
X-Forwarded-Encrypted: i=1; AL+hErEdFHxX2QuYy8FIfsJTz1aPpg/dzZbPLu6/foIMTsmBai6iZ76yuwpBibPXYqd2ErWiEpcSAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGwDNXBxPMgBkd7LVFk8oqeQxRtXfs672D/FPbOGZTi983d/MZR
	qa/SPsuMt2mr1Umrw8YjEVHTB4hrje8okWC1L2A9yRfpExxJGDPLtkSMULrZqNWP3w==
X-Gm-Gg: AZFdTZcMxu6IKHpjTYa1Pogx7vFwtED7aTijKR0VfFCvbyQkcpwlJmzOs3w4Qo8MxA2
	iHDi0R3Q4PN3t5/KuLZxZbFUTynvOu0z5a/IlrwnnCQBQldbhbaXHJEVis67kmxNv3M22eIJMU2
	9HtFkJ2jIVF2TxELt5Y7GD6Ngl3Alhf3drwYNgYYyxwFQ86bMBtHKl42qa+vpUS1g2Qn8zGbeqW
	97IYgogTb0F559bWz/pM+sesDlZ6jC0RWEfbvX/PCiP7DzLefFfR6/wVzmtzjzi59s60kBjWMub
	lsSh34ereCr3D6koSlYytDRPOcLPwXP4HoL1gE2hJi0uFbjGfzj/VkCR/kGhhV+lOLU66YurziC
	kbVEKsibPQdDcB1qV3iSdg/twCjHV7tUyhdUruyLpKY0WRKs4aSWXITvo/kVCM60RmsryCu17iL
	qHotyYOJWH1lLw9Juvz2JmMRWtxu6fMLI1VG5qiG/t+JA+7Es7i9Lx/DqfBMv7EphO/QBE4SUkt
	w4D9LVwxs6unjsdBGouq18gjkNFLaXnbfolFJ/SsUCLUJIebgjuNCshsZfa7M46uje1Dg9rpjNp
	mKwnKV5QzvBV6GK/0dQFCz5pMeEeUTYwV1zf4AcjaUWwaC+GaKGwRWLaeoLTcuZr6vJah12W3Qw
	9SKdXQMT2/ytpdn1Dl8U1ABfLgRoNyQ3Yu+UfS+H2t/uTAwvGvNU22+6N4pA4RjCd
X-Received: by 2002:a17:902:f683:b0:2e5:9bdf:6b65 with SMTP id d9443c01a7336-2f53d93da46mr897015ad.0.1797455210832;
        Wed, 16 Dec 2026 13:06:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm6128243b3a.5.2026.12.16.13.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:06:50 -0800 (PST)
Date: Wed, 16 Dec 2026 21:06:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
Message-ID: <ayL8OcNuyCXTCpuB@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
 <ayLgasbsQEZZdj1P@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <ayLgasbsQEZZdj1P@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_130653_750005_228B6953 
X-CRM114-Status: GOOD (  11.46  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:03:06PM +0000, Chris Down wrote:
>Hi Samiullah,
>
>Thanks, I've reproduced .finish() going AWOL in the next kernel when
>holding liveupdate_flb_get_outgoing() across kexec, and have verified that
>this patch fixes it.

Thanks for testing.
>
>But that said isn't it basically the same in intent as this patch from
>Pasha [0]?

I think that patch is moving the FLB serialization early out of reboot
so it can be done in early freeze, so intent is maybe different. Also I
looked at the code and it seems it is still using the shared count, so
that might not fix it.
>
>Chris
>
>[0]: https://lore.kernel.org/all/20261118212845.2855249-5-pasha.tatashin@soleen.com/

Thanks,
Sami

