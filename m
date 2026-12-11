Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97821606A31A
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 19:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pU/3ABLL;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pnMLBedf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=; b=pU/3ABLLI73BGiwU0ycDQ/DaZz
	7clmnQ6n0fXKkiRe7rRGGvpDVdo3dC75v4kXDbu7I/BYw8uRRKQCwT2RAWF56Xa+jSUuVpnunVzi/
	4XyiUvw6Whf0YFg8ugdZ0IUqvlpq/UGt85xIqXU+JQgw+IxX++WDIa8uPRmlBIVGufwIFBwrlzSxE
	cwtBBmqoKVCIpbYmOjDYSNfPD40lMf9H+3KlMHbzAb6qWrM8yCzOB9/dlol5tBjZ25vt5zG+lFM0D
	kWJhua9hM2SVfX+SdwcHM35BxSB+kvRVADLYWzxJ2bviFNRXqiqDgbwNPY389GH7H8lUPtPGziey2
	cxrbhquw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc625-00000001l8v-3RdD;
	Fri, 11 Dec 2026 19:11:53 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc623-00000001l6a-0kvV
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 19:11:52 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b4c685c751so10752927b3.1
        for <kexec@lists.infradead.org>; Fri, 11 Dec 2026 11:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797016310; x=1797621110; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=pnMLBedfnfx6VpobvtWfW0ouyhJ5MoT+/lgCN5JIM5AnHgSFm3x2E3KW52+lacJ4Wr
         DLobcmVzUvDxgh4y0H2u6MbCCdXt9Kua/vqOXRkG5iStR7RJTwqGHTWIHOk4UxFPKMLf
         jCaxtvOQjEC6cPSpGmujs1zan6Pid1r8WY0io=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016310; x=1797621110;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=HWMg2v+goO+IWVUWGZ59c7fDx9xXCLVj1ZSdCSxVdEneravwEaLN24Feqi3tuutCuQ
         Cq1tsr9PhIPAJfsvrDyZf8sKdGTVidTeaTL5vHS58pYKTJqgrlUasAYJqsQ1y18hm8o1
         VfbK2PTx8/gJkzudJVo9gXO9cPvVsuhopwUpF0umBmDnjLtVyIrBpM2AYEjVf7eJRva8
         fz4VrwKwdPLDUlxpBO9H6kAfUx7am4giGYDXVR5HPk+mlL+9m6FQ1UG0r1tlQHANJz4C
         rgTVh/RWeVKwagaaHBlcgRmjt7wpASHHWdliOuz5MBJmkN4fq8QBCcmuNgsBRzqI1dXY
         KE8w==
X-Forwarded-Encrypted: i=1; AL+hErE2pKr4YBEbuVyULItBi1fMiymVds8ohrf2oS7S5ZkN1Yy66TIWRJdJcXKcUY7T1C5ap3Yfew==@lists.infradead.org
X-Gm-Message-State: AB4q+uFKJK+BI027RiO4RD9KVlOU+NLJ0bXDWVMZCYBdfCNrWDSjRGIl
	VM69WSP5eIh4EOGrfH24PfgPKtNPuxes7MqFIdRoDKd7WKBXNQmjYLiWC5eYgcdy7lI=
X-Gm-Gg: AZFdTZfO+nPOyVQI1SemcD/R3APUP2fADXYin3xAgPMFJQhaYGPjKwGR2ZkdQ5JXEpA
	OKSggymYTcCucngmtU066EMfKni+V96+gD7HRN9E9q/mOa3tv5ToK/vHRLhExZY7+3ztoVQeaef
	j54qoe/pfv146djVhGg29TirGyQgyXFSoerxL34clPAtW0KnHTn1ZV57tOQBKNBFD7yjhB9v9Rd
	FBYyxwfhDae4aTlc1dSp9UdRyFiiS2uTvYfRmWQ/267yx832U+s04oRWJXtoPQeyWMXxO8j4I32
	mIARbum+ov28Aw84jMxTSSgArt4Sxw+EyoH8HXmnzRiI0vc91OiAB7AIJP1O9lWCVuOQjO7n8n/
	wasyD4+sd83erBoOJrhctJo4//Ipn+EVNw6cP4noq6N/C82ywSpWHAHB9N5uhguWz/+NenZrGhB
	fVdayYgMqz25jNI9K1U9v5YuTdRRkPsglZcNbcNm09TEY4duWQQ/VcMU04ygtsBJUk8Zn8S+YWS
	MnQBYlxQpruqzah4PS1pZTcmOYha5NXPtrC4fI7CNgFRBKSJPnyK+xf2kG2gXofSMTf+sScPJ8K
	kJ/daTpgotFBOSy4/CszQSeWmlHdLUQvyAo3zk2OvMHlaeCemYDEX/IrBvu6zcHFhbCUhJJ+A3Q
	dZ9oAawCMptwE6DhLmTnC3URnspstpYCvt7fxRAb/fXwU3des9KrUbhzj/ieKbXbf6kdbe5KPnW
	76I+wk+4Mpw5uwTETrCo4Mx8Dc1l5HDSPGCrb2QtCjM4SYQ9elqyJAHZ+p+OjiMutYpYTOV38Q6
	LNlTdeamsguaG2zy08=
X-Received: by 2002:a05:690c:a188:b0:8b5:a078:1ce8 with SMTP id 00721157ae682-8b75ead7826mr13433267b3.64.1797016309788;
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm14185307b3.44.2026.12.11.11.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:47 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Message-ID: <axxK87BxpolmhEgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111151_244675_43549916 
X-CRM114-Status: UNSURE (   9.58  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>I hadn't checked your other patch at the time. Feel free to use
>Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

Thanks for the review!

We may also want to hold to see what people think about my other patch [0].
It makes for_each_free_mem_range() only walk memory that memblock itself
can allocate, so it fixes this for everything that uses the walk rather
than only for memtest, and then memtest.c doesn't need to know about KHO at
all.

If we go that way then this patch isn't needed, so I think it should wait
until Mike has said which way to go.

The two do behave differently for users, but not in a way that matters too
much: with this patch memtest= is skipped on a KHO boot and with the other
it still runs, but it only tests the KHO bootmem.

Thanks!

Chris

[0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

